# Commandes

Chaque commande a sa page, son aide avec ses paramètres et ses exemples (en anglais) : cliquez sur
son nom. `Get-Help <commande> -Full` donne la même aide dans PowerShell, et `Get-Help <commande> -Online`
ouvre sa page. Les commandes qui modifient le domaine acceptent `-WhatIf` et `-Confirm`. Les paramètres qui
prennent un compte (`-ApplyTo`, `-DenyTo`, `-Account`) complètent les [comptes bien connus](well-known-accounts.md)
avec Tab.

Les commandes de HMAD s'appellent `Verbe-HMADNom` depuis la 1.0.0. Leurs noms d'avant, `Verbe-PSGPONom`, en
sont des alias : `Get-PSGPODirectory` lance `Get-HMADDirectory`, `New-PSGPO` lance `New-HMADGpo`, et un script
écrit pour HGPM fonctionne comme avant. La page d'une commande donne son alias. Les commandes nommées comme
celles de Microsoft (`Get-GPO`, `Get-ADUser`) et les consoles (`Show-GPOManagerAvalonia`) gardent leur nom.

## Le domaine

| Commande | Fait |
|---|---|
| [`Get-HMADDirectory`](commands/get-hmaddirectory.md) `[-Server] [-Credential] [-UseSsl] [-Port]` | lit le domaine en LDAP : ses OU, GPO, liens, les droits du compte, la configuration du domaine et son workflow d'approbation |
| [`Import-HMADDirectory`](commands/import-hmaddirectory.md) `-Path` | lit un domaine depuis une description JSON (hors ligne, démonstrations, tests) |
| [`Show-GPOManagerAvalonia`](commands/show-gpomanageravalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-NoDirectory] [-PolicyDefinitions] [-UICulture] [-Language]` | ouvre la console |
| [`Get-HMADConfiguration`](commands/get-hmadconfiguration.md) `[-Directory] [-Server]` | la configuration utilisée, et d'où elle vient |
| [`Show-ConfigurationAvalonia`](commands/show-configurationavalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-Language]` | ouvre la fenêtre de la configuration du domaine : chaque paramètre, sa valeur et sa valeur par défaut, modifiés et enregistrés dans SYSVOL par un administrateur du domaine |
| [`Test-HMADHealth`](commands/test-hmadhealth.md) `[-Name] [-Directory] [-Server] [-DomainController]` | vérifie les GPO comme GPMC et gpotool : leur dossier et leurs versions dans SYSVOL, leurs extensions côté client, les dossiers sans GPO, les liaisons, et leur réplication sur chaque contrôleur de domaine |
| [`Test-HMADSecurityPosture`](commands/test-hmadsecurityposture.md) `[-Directory] [-Server] [-SystemLog]` | vérifie qui peut créer, modifier et lier des GPO hors du Tier 0 et du workflow, et à qui sont les dossiers de SYSVOL que lisent les ordinateurs et les consoles ; les constats High dans le journal du système |
| [`Get-HMADReplicationStatus`](commands/get-hmadreplicationstatus.md) `[-Name] [-Directory] [-Server] [-DomainController]` | compare les GPO de chaque contrôleur de domaine, dans son annuaire et son SYSVOL, à la référence, comme l'onglet État de GPMC |

## Les GPO

| Commande | Fait |
|---|---|
| [`Find-HMADGpo`](commands/find-hmadgpo.md) `[-Name] [-Id] [-LinkedTo] [-Linked\|-NotLinked] [-WmiFilter] [-Account [-Permission]] [-Extension] [-Setting] [-Status] [-ApprovalState] [-Comment]` | recherche des GPO, comme la recherche de GPMC |
| [`New-HMADGpo`](commands/new-hmadgpo.md) `-Name [-Template\|-StarterGpo] [-Status Enabled\|ComputerOnly\|UserOnly] [-Comment]` | crée une GPO, vide, à partir d'un modèle ou d'un objet GPO Starter |
| [`Copy-HMADGpo`](commands/copy-hmadgpo.md) `-Name -TargetName [-CopyAcl]` | copie une GPO dans une nouvelle GPO de son domaine, comme Copier et Coller de GPMC : ses paramètres, son état, son filtre WMI et son commentaire, pas ses liens |
| [`Get-HMADStarterGpo`](commands/get-hmadstartergpo.md) `[-Name]` | les objets GPO Starter du domaine, Système et Personnalisés |
| [`New-HMADStarterGpo`](commands/new-hmadstartergpo.md) `-Name [-Description] [-FromGpo]` | crée un objet GPO Starter, vide ou avec les modèles d'administration d'une GPO |
| [`Remove-HMADStarterGpo`](commands/remove-hmadstartergpo.md) `-Name` | supprime des objets GPO Starter personnalisés |
| [`Get-HMADModeling`](commands/get-hmadmodeling.md) `[-Computer] [-ComputerGroup] [-User] [-UserGroup] [-Site] [-Loopback] [-FalseWmiFilter]` | les GPO qu'un ordinateur et un utilisateur appliqueraient, d'après l'annuaire, comme la modélisation de GPMC |
| [`Get-HMADResult`](commands/get-hmadresult.md) `[-ComputerName] [-User] [-Scope] [-Path]` | ce qu'un ordinateur et un utilisateur ont appliqué, comme les résultats de stratégie de groupe (gpresult, samba-gpupdate --rsop) |
| [`Invoke-HMADUpdate`](commands/invoke-hmadupdate.md) `[-ComputerName] [-Target] [-User] [-Force]` | fait appliquer leurs GPO aux ordinateurs tout de suite (gpupdate, Invoke-GPUpdate, samba-gpupdate) |
| [`Remove-HMADGpo`](commands/remove-hmadgpo.md) `-Name [-BackupPath] [-NoBackup]` | supprime des GPO et leurs liens, sauvegardées d'abord |
| [`Approve-HMADGpo`](commands/approve-hmadgpo.md) `-Name [-CreatorRights ReadOnly\|EditSettings] [-ApplyTo] [-DenyTo] [-CreateFilteringGroups] [-GroupContainer] [-BackupPath]` | approuve des GPO en attente d'approbation, avec leur filtrage de sécurité (et ses groupes) |
| [`Initialize-HMADWorkflow`](commands/initialize-hmadworkflow.md) `[-Apply]` | vérifie, et avec `-Apply` pose, la délégation de la création de GPO aux créateurs, une fois le magasin central créé |
| [`New-HMADLink`](commands/new-hmadlink.md) `-Name -Target [-Enforced] [-Disabled]` | lie des GPO au domaine ou à une OU, avec la plus faible priorité |
| [`Set-HMADLink`](commands/set-hmadlink.md) `-Name -Target [-Enabled] [-Enforced] [-Order]` | active, désactive, applique (Enforced) ou déplace des liens |
| [`Remove-HMADLink`](commands/remove-hmadlink.md) `-Name -Target` | supprime des liens, les GPO restent |
| [`Set-HMADInheritance`](commands/set-hmadinheritance.md) `-Target -Blocked` | bloque l'héritage du domaine ou d'une OU, ou non |
| [`Get-HMADInheritance`](commands/get-hmadinheritance.md) `-Target` | les liens du domaine ou d'une OU par ordre de lien, et les GPO qui s'y appliquent par priorité, comme les onglets de GPMC |
| [`Set-HMADGpo`](commands/set-hmadgpo.md) `-Name [-NewName] [-Status Enabled\|ComputerOnly\|UserOnly\|Disabled] [-WmiFilter] [-NoWmiFilter] [-Comment]` | renomme une GPO, règle le statut, le filtre WMI et le commentaire de GPO |
| [`Get-HMADPermission`](commands/get-hmadpermission.md) `-Name` | les autorisations de GPO, comme l'onglet Délégation de GPMC : chaque compte et son niveau |
| [`Get-HMADReport`](commands/get-hmadreport.md) `-Name`, `-All` `[-ReportType Object\|Xml\|Html] [-Path]` | le rapport de GPO, comme Get-GPOReport de GPMC : détails, liens, délégation, paramètres, et ce que HMAD n'interprète pas |
| [`Set-HMADPermission`](commands/set-hmadpermission.md) `-Name -Account [-Permission GpoRead\|GpoApply\|GpoEdit\|GpoEditDeleteModifySecurity\|None] [-SecurityFiltering Add\|Remove]` | donne un niveau à un compte sur des GPO, ou change leur filtrage de sécurité, dans l'annuaire et dans SYSVOL |
| [`Get-HMADWmiFilter`](commands/get-hmadwmifilter.md) `[-Name]` | les filtres WMI du domaine, leurs requêtes et leurs GPO |
| [`New-HMADWmiFilter`](commands/new-hmadwmifilter.md) `-Name -Query [-Namespace] [-Description]` | crée un filtre WMI |
| [`Set-HMADWmiFilter`](commands/set-hmadwmifilter.md) `-Name [-NewName] [-Description] [-Query] [-Namespace]` | modifie le nom, la description ou les requêtes d'un filtre WMI |
| [`Remove-HMADWmiFilter`](commands/remove-hmadwmifilter.md) `-Name` | supprime des filtres WMI qu'aucune GPO n'utilise |
| [`Export-HMADWmiFilter`](commands/export-hmadwmifilter.md) `-Name -Path [-Force]`, `-InputObject -Path [-Domain]` | exporte des filtres WMI en fichiers `.mof`, comme GPMC ; avec `-InputObject`, des filtres écrits sans domaine |
| [`Import-HMADWmiFilter`](commands/import-hmadwmifilter.md) `-Path [-Name]` | crée des filtres WMI à partir de fichiers `.mof` de GPMC ou de HMAD |
| [`Get-HMADWmiFilterPermission`](commands/get-hmadwmifilterpermission.md) `[-Name]` | qui crée des filtres WMI (sans `-Name`), qui modifie chaque filtre, comme les onglets Délégation de GPMC |
| [`Show-WmiFilterCreatorAvalonia`](commands/show-wmifiltercreatoravalonia.md) `[-Path] [-Server] [-Credential] [-UseSsl] [-Language]` | ouvre le créateur de filtres WMI : requêtes prêtes à l'emploi, générateur de requête, vérification, test, export `.mof`, création dans le domaine |
| [`Get-HMADWmiQueryTemplate`](commands/get-hmadwmiquerytemplate.md) `[-Id] [-Category] [-Value]` | les requêtes WQL prêtes à l'emploi du créateur, leurs paramètres remplis |
| [`Test-HMADWmiFilter`](commands/test-hmadwmifilter.md) `-Query [-Namespace]`, `-InputObject`, `-Path` `[-ComputerName] [-Credential]` | teste un filtre WMI sur un ordinateur, comme Windows l'évalue (Windows) |
| [`Set-HMADWmiFilterPermission`](commands/set-hmadwmifilterpermission.md) `[-Name] -Account -Permission WmiCreate\|WmiEdit\|WmiFullControl\|None` | délègue la création des filtres WMI, ou la modification d'un filtre, avec les ACE de GPMC |

Un nom donné avec `-Name` est le nom de la GPO, crochets compris (`Servers [Lyon]`) ; avec `*` ou `?`, c'est un motif. Deux GPO de même nom sont prises chacune.

`-Directory` (venant de `Get-HMADDirectory`) ou `-Server` donne le domaine à chacune ; sans eux,
le domaine de l'ordinateur est lu.

```powershell
$Directory = Get-HMADDirectory -Server dc.hardenbox.labo
New-HMADGpo -Directory $Directory -Name 'T1 - Servers - Proxy' -Status ComputerOnly
Approve-HMADGpo -Directory $Directory -Name 'T1 - Servers - Proxy' -ApplyTo 'APPLY_T1 - Servers - Proxy'
```

## Les sauvegardes

| Commande | Fait |
|---|---|
| [`Backup-HMADGpo`](commands/backup-hmadgpo.md) `-Path [-Name] [-Comment] [-Label] [-Approve] [-Force]` | sauvegarde les GPO qui ont changé depuis leur dernière sauvegarde |
| [`Get-HMADBackup`](commands/get-hmadbackup.md) `-Path [-Name] [-Id] [-Label] [-Approved] [-Template] [-Deleted]` | liste les sauvegardes, la plus récente d'abord ; `-Deleted` : la corbeille |
| [`Compare-HMADBackup`](commands/compare-hmadbackup.md) `-ReferenceBackup -DifferenceBackup` | ce qui a changé entre deux sauvegardes, paramètre par paramètre |
| [`Restore-HMADGpo`](commands/restore-hmadgpo.md) `-Backup [-NoBackup] [-RestoreLink]` | remet une GPO comme une sauvegarde la contient, ou recrée une GPO supprimée |
| [`Remove-HMADBackup`](commands/remove-hmadbackup.md) `-Backup` | supprime définitivement une GPO de la corbeille : toutes ses sauvegardes |
| [`Set-HMADBackup`](commands/set-hmadbackup.md) `-Backup [-Comment] [-AddLabel] [-RemoveLabel] [-Approve] [-Unapprove]` | modifie les notes d'une sauvegarde |
| [`Get-HMADDrift`](commands/get-hmaddrift.md) `-Path [-Name] [-Label]` | compare chaque GPO à sa version approuvée : `InSync`, `Drifted`, `NotApproved` |
| [`Get-HMADGpmcBackup`](commands/get-hmadgpmcbackup.md) `-Path [-Name]` | les sauvegardes de GPMC (`Backup-GPO`) d'un dossier |
| [`Import-HMADGpo`](commands/import-hmadgpo.md) `-Path -TargetName [-SourceName] [-BackupId] [-MigrationTable] [-Exclusive] [-CreateIfNeeded] [-BackupPath] [-NoBackup]` | importe les paramètres d'une sauvegarde (GPMC ou HMAD) dans une GPO, avec une table de migration |
| [`Get-HMADMigrationEntry`](commands/get-hmadmigrationentry.md) `-Path [-Name] [-IncludePermission]` | les comptes et chemins UNC que référencent les paramètres de sauvegardes |
| [`New-HMADMigrationTable`](commands/new-hmadmigrationtable.md) `-Path -BackupPath [-Name] [-IncludePermission] [-MapByRelativeName] [-Force]` | écrit une table de migration (`.migtable`) pour des sauvegardes, comme GPMC l'écrit |
| [`Get-HMADMigrationTable`](commands/get-hmadmigrationtable.md) `-Path` | lit une table de migration de GPMC, vérifiée |
| [`Get-HMADAuditLog`](commands/get-hmadauditlog.md) `[-Path] [-Domain] [-Name] [-Action] [-Account] [-After] [-Before]` | ce que les consoles et les commandes ont modifié dans le domaine, le plus récent d'abord |
| [`Show-AuditLogAvalonia`](commands/show-auditlogavalonia.md) `[-Path] [-Directory \| -Server] [-Language]` | ouvre le journal d'audit dans une fenêtre : filtré par période, domaine, action et une recherche, les détails d'une modification, les modifications affichées exportées en CSV |
| [`Initialize-HMADAuditShare`](commands/initialize-hmadauditshare.md) `[-Path] [-Directory \| -Server]` | prépare le partage du journal d'audit central : un dossier par tier, les droits des rôles |
| [`Initialize-HMADBackupShare`](commands/initialize-hmadbackupshare.md) `[-Path] [-Directory \| -Server]` | prépare le partage des sauvegardes centrales : pour le Tier 0 seulement |
| [`Import-HMADAuditLog`](commands/import-hmadauditlog.md) `-Path [-Destination] [-Remove]` | déplace le journal d'une console dans le journal central, chaque modification dans le dossier du tier de son compte |
| [`Invoke-HMADAuditRetention`](commands/invoke-hmadauditretention.md) `[-Path] [-RetentionMonths] [-Directory \| -Server]` | archive les mois du journal d'audit plus anciens que sa rétention, puis supprime leurs fichiers |
| [`Register-HMADEventSource`](commands/register-hmadeventsource.md) | enregistre la source d'événements HMAD du journal des événements Windows, une fois par ordinateur |

```powershell
Backup-HMADGpo -Path /srv/gpo-backups -Comment 'Chaque nuit'
Get-HMADDrift -Path /srv/gpo-backups | Where-Object State -EQ 'Drifted' | ForEach-Object Changes
```

## Policy Analyzer

| Commande | Fait |
|---|---|
| [`Show-PolicyAnalyzerAvalonia`](commands/show-policyanalyzeravalonia.md) `[-Path] [-Directory \| -Server] [-PolicyDefinitions] [-Language]` | ouvre Policy Analyzer : des jeux de règles comparés dans une fenêtre, comme le fait Policy Analyzer |
| [`Get-HMADPolicyRuleSet`](commands/get-hmadpolicyruleset.md) `-Path \| -Name \| -Backup \| -GpmcBackupPath [-SetName]` | lit des fichiers `.PolicyRules` (les baselines de sécurité de Microsoft), ou fait un jeu de règles de GPO du domaine, de sauvegardes HMAD ou GPMC |
| [`Compare-HMADPolicyRuleSet`](commands/compare-hmadpolicyruleset.md) `-RuleSet [-DifferenceOnly] [-ConflictOnly]` | compare des jeux de règles paramètre par paramètre, une colonne par jeu, comme Policy Analyzer |
| [`Export-HMADPolicyRuleSet`](commands/export-hmadpolicyruleset.md) `-RuleSet -Path [-Force]` | enregistre des jeux de règles dans un fichier `.PolicyRules`, que Policy Analyzer et `LGPO.exe /p` lisent |
| [`Export-HMADPolicyRuleComparison`](commands/export-hmadpolicyrulecomparison.md) `-InputObject -Path [-All] [-Force]` | enregistre une comparaison dans un classeur Excel, avec les couleurs de Policy Analyzer |
| [`Import-HMADPolicyRuleSet`](commands/import-hmadpolicyruleset.md) `-RuleSet -TargetName [-PolicyName] [-Replace] [-CreateIfNeeded] [-BackupPath] [-NoBackup]` | écrit les paramètres d'un jeu de règles dans une GPO du domaine, comme `LGPO.exe /p` l'applique à un ordinateur |

```powershell
$baseline = Get-HMADPolicyRuleSet -Path .\MSFT-Win11-v25H2.PolicyRules
$domaine = Get-HMADPolicyRuleSet -Name 'Postes - *' -SetName 'Domaine'
Compare-HMADPolicyRuleSet -RuleSet $baseline, $domaine -DifferenceOnly | Export-HMADPolicyRuleComparison -Path ./Differences.xlsx
```

## Modèles d'administration

| Commande | Fait |
|---|---|
| [`Initialize-HMADAdmx`](commands/initialize-hmadadmx.md) `-Path [-UICulture]` | charge les fichiers ADMX et ADML d'un dossier (PolicyDefinitions local ou magasin central) |
| [`Install-HMADAdmx`](commands/install-hmadadmx.md) `[-UICulture] [-AllLanguages] [-Path] [-CentralStore] [-MsiPath] [-Force]` | installe les fichiers ADMX de Windows depuis le paquet de Microsoft (vérifiés), dans un dossier ou le magasin central du domaine |
| [`Install-HMADProductAdmx`](commands/install-hmadproductadmx.md) `-Name\|-SourcePath [-UICulture] [-AllLanguages] [-Path] [-CentralStore] [-PackagePath] [-Force]` | installe les fichiers ADMX d'autres produits (Office, Firefox, Adobe, Edge, Chrome, Google Update) depuis leurs éditeurs (vérifiés), ou de tout produit depuis un dossier, dans un dossier ou le magasin central du domaine |
| [`Get-HMADProductAdmx`](commands/get-hmadproductadmx.md) `[-Name]` | les produits dont elle installe les fichiers ADMX, la version épinglée et ses langues |
| [`Get-HMADPolicy`](commands/get-hmadpolicy.md) `[-Scope Machine\|User]` | les stratégies chargées |
| [`Get-HMADCategory`](commands/get-hmadcategory.md) | leurs catégories |
| [`Get-HMADSupportedOn`](commands/get-hmadsupportedon.md) | les plateformes qu'elles prennent en charge |

```powershell
Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions -UICulture fr-FR
Get-HMADPolicy -Scope Machine | Where-Object DisplayName -Like '*biom*' | Select-Object DisplayName, Registry
```

## Le module

| Commande | Fait |
|---|---|
| [`Start-HMAD`](commands/start-hmad.md) `[-View] [-Server] [-Credential] [-UseSsl] [-Language] [-FormPath] [-FormCommand]` | ouvre [la fenêtre HMAD](../features/start-hmad.md) : tous les outils du module, sur le même domaine |
| [`Test-HMADUpdate`](commands/test-hmadupdate.md) `[-Prerelease] [-Quiet] [-Repository]` | dit si une version plus récente de HMAD, ou de ses add-ons, est sur la PowerShell Gallery, et la commande qui l'installe |
| [`Register-HMADAddOn`](commands/register-hmadaddon.md) `-Name -Contract [-Version] [-Edition] [-WindowLogo] [-ReportHtml]` | pour un add-on ([add-ons](../technical/add-ons.md)) : l'enregistre quand il est importé, avec ses points d'accroche |
| [`Get-HMADAddOnConfiguration`](commands/get-hmadaddonconfiguration.md) `-Name [-Directory]` | pour un add-on : une copie de ses réglages pour le domaine (`AddOns.<nom>`) |
| [`Save-HMADAddOnConfiguration`](commands/save-hmadaddonconfiguration.md) `-Directory -Name -Settings` | pour un add-on : écrit ses réglages pour le domaine, les autres tels quels (un administrateur du domaine) |
| [`Get-HMADInterfaceLanguage`](commands/get-hmadinterfacelanguage.md) `[-ListAvailable]` | la langue de l'interface des consoles, pour les textes d'un add-on |

## Les formulaires du domaine

| Commande | Fait |
|---|---|
| [`Get-HMADForm`](commands/get-hmadform.md) `[-Name] [-Directory\|-Path]` | les formulaires que [Forms.json](../features/forms.md) peut modifier, et leurs champs |
| [`Export-HMADForm`](commands/export-hmadform.md) `-Path -Name\|-Directory [-Force]` | écrit un Forms.json de départ, ou celui du domaine |
| [`Test-HMADForm`](commands/test-hmadform.md) `-Path [-Directory]` | vérifie un Forms.json, ses attributs avec le schéma de la forêt aussi |
| [`Import-HMADForm`](commands/import-hmadform.md) `-Path -Directory` | donne les formulaires d'un fichier au domaine |
| [`Remove-HMADForm`](commands/remove-hmadform.md) `-Directory` | supprime les formulaires du domaine : ils sont de nouveau ceux de HMAD |

## Utilisateurs et ordinateurs

| Commande | Fait |
|---|---|
| [`Show-UsersAndComputersAvalonia`](commands/show-usersandcomputersavalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-Language]` | ouvre la console des utilisateurs et des ordinateurs, comme Utilisateurs et ordinateurs Active Directory : l'arborescence du domaine, les conteneurs et les objets du conteneur sélectionné, les fonctionnalités avancées, Actualiser |
| [`Get-HMADObject`](commands/get-hmadobject.md) `[-Container] [-Type] [-Advanced] [-Directory] [-Server] [-Credential] [-UseSsl]` | donne les objets d'un conteneur, comme la liste d'Utilisateurs et ordinateurs Active Directory : ses utilisateurs, groupes, ordinateurs, contacts et autres objets, sur un niveau, lus quand la commande s'exécute |
| [`Find-HMADObject`](commands/find-hmadobject.md) `[[-Name]] [-SearchBase] [-Type] [-Advanced] [-First] [-Directory] [-Server] [-Credential] [-UseSsl]` | recherche les utilisateurs, groupes, ordinateurs et contacts d'un conteneur et en dessous dont le nom commence par le texte, comme Rechercher d'Utilisateurs et ordinateurs Active Directory (résolution de nom ambiguë), les 1000 premiers par défaut |
| [`Get-HMADObjectProperty`](commands/get-hmadobjectproperty.md) `[-DistinguishedName] [-Advanced] [-Directory] [-Server] [-Credential] [-UseSsl]` | donne les propriétés d'un objet, comme ses pages de propriétés dans Utilisateurs et ordinateurs Active Directory : Général, Compte, Membre de, Membres, Objet... selon son type, et avec `-Advanced` tous ses attributs |

Sans `-Server`, le domaine est lu sur son émulateur PDC, là où la configuration du domaine est
écrite. Sous Linux, prenez d'abord un ticket Kerberos (`kinit`).

```powershell
$Directory = Get-HMADDirectory -Server dc.hardenbox.labo -SkipGpo
$Directory.GetRootContainer().Children | Format-Table Name, Kind, DistinguishedName
Get-HMADObject -Directory $Directory -Container "CN=Users,$($Directory.Domain.DistinguishedName)"
$Directory.GetContainers() | Get-HMADObject -Directory $Directory -Type Computer | Format-Table Name, OperatingSystem, IsDisabled
```

## Nouveaux objets

Les objets que Nouveau d'Utilisateurs et ordinateurs Active Directory crée, dans un conteneur
(`-Path`, son nom unique), écrits sur le contrôleur de domaine d'où le domaine est lu, puis dans le
journal d'audit ; un add-on peut les refuser. Un nom déjà présent, un nom de compte déjà utilisé, un
caractère qu'un nom de compte ne peut pas contenir sont refusés avant toute écriture.

| Commande | Fait |
|---|---|
| [`New-HMADUser`](commands/new-hmaduser.md) `-Name -Path [-GivenName] [-Surname] [-DisplayName] [-SamAccountName] [-UserPrincipalName] [-AccountPassword \| -GeneratePassword [-Kind]] [-ChangePasswordAtLogon] [-PasswordNeverExpires] [-Disabled]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | crée un utilisateur : ses noms d'ouverture de session faits de ses noms par défaut, son mot de passe tapé ou généré (donné une fois), activé quand il en a un ; un mot de passe que la stratégie refuse ne laisse rien |
| [`New-HMADGroup`](commands/new-hmadgroup.md) `-Name -Path [-SamAccountName] [-GroupScope] [-GroupCategory]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | crée un groupe : Global et Sécurité par défaut |
| [`New-HMADComputer`](commands/new-hmadcomputer.md) `-Name -Path [-SamAccountName]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | crée le compte d'un ordinateur avant qu'il rejoigne le domaine |
| [`New-HMADContact`](commands/new-hmadcontact.md) `-Name -Path [-GivenName] [-Surname] [-DisplayName] [-EmailAddress]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | crée un contact : une personne sans compte |
| [`New-HMADOrganizationalUnit`](commands/new-hmadorganizationalunit.md) `-Name -Path [-Description] [-ProtectedFromAccidentalDeletion]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | crée une unité d'organisation, protégée contre la suppression accidentelle par défaut |

```powershell
$users = "OU=Users,OU=Paris,$($Directory.Domain.DistinguishedName)"
New-HMADUser -Directory $Directory -Path $users -Name 'Zoe Martin' -GivenName Zoe -Surname Martin -SamAccountName zmartin -GeneratePassword -ChangePasswordAtLogon
New-HMADGroup -Directory $Directory -Path $users -Name 'GL-Paris-Print' -GroupScope DomainLocal
```

## Renommer, déplacer, supprimer

Renommer, Déplacer et Supprimer d'Utilisateurs et ordinateurs Active Directory, pour un objet ou un
conteneur (`-Identity` : un nom unique, un nom de compte ou un nom, ou les objets du pipeline),
écrits sur le contrôleur de domaine d'où le domaine est lu, puis dans le journal d'audit ; un add-on
peut les refuser. Le contrôleur de domaine garde les liens : les groupes suivent un objet renommé ou
déplacé.

| Commande | Fait |
|---|---|
| [`Rename-HMADObject`](commands/rename-hmadobject.md) `-Identity -NewName [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | renomme un objet ou un conteneur (son CN ou son OU) |
| [`Move-HMADObject`](commands/move-hmadobject.md) `-Identity -TargetPath [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | déplace un objet ou un conteneur vers un conteneur de l'arborescence, pas un conteneur sous lui-même |
| [`Remove-HMADObject`](commands/remove-hmadobject.md) `-Identity [-Recursive]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | supprime un objet ou un conteneur (avec ce qu'il contient : `-Recursive`) ; un objet protégé contre la suppression accidentelle est refusé ; demande confirmation |
| [`Set-HMADObject`](commands/set-hmadobject.md) `-Identity [-Replace] [-Add] [-Remove] [-Clear] [-ProtectedFromAccidentalDeletion] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | modifie les attributs d'un objet (valeurs remplacées, ajoutées, retirées, effacées), comme ses propriétés et l'Éditeur d'attributs ; le protège contre la suppression accidentelle, ou plus |

```powershell
Move-HMADObject -Directory $Directory -Identity amartin -TargetPath "OU=Disabled Objects,$($Directory.Domain.DistinguishedName)"
Set-HMADObject -Directory $Directory -Identity "OU=Staging,$($Directory.Domain.DistinguishedName)" -ProtectedFromAccidentalDeletion $false
Set-HMADObject -Directory $Directory -Identity amartin -Replace @{ title = 'Comptable'; department = 'Finance' } -Add @{ otherTelephone = '05 49 00 00 02' } -Clear pager
Remove-HMADObject -Directory $Directory -Identity "OU=Staging,$($Directory.Domain.DistinguishedName)" -Recursive
```

## Les membres des groupes

Les membres d'un groupe, comme Ajouter à un groupe et les pages Membres et Membre de d'Utilisateurs
et ordinateurs Active Directory les modifient ; les membres (`-Members`) par nom unique, nom de
compte ou nom. Un groupe contient ce que son étendue lui permet : un groupe global des utilisateurs,
des ordinateurs et des groupes globaux ; un groupe universel aussi des groupes globaux et universels ;
un groupe de domaine local tous. Ceux déjà membres, ou plus membres, sont laissés ; un compte n'est
pas retiré de son groupe principal.

| Commande | Fait |
|---|---|
| [`Add-HMADGroupMember`](commands/add-hmadgroupmember.md) `-Identity -Members [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | ajoute des utilisateurs, groupes, ordinateurs ou contacts à un groupe |
| [`Remove-HMADGroupMember`](commands/remove-hmadgroupmember.md) `-Identity -Members [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | retire des membres d'un groupe ; demande confirmation |

```powershell
Add-HMADGroupMember -Directory $Directory -Identity 'GL-Paris-Share-RW' -Members amartin, bdurand
Remove-HMADGroupMember -Directory $Directory -Identity 'GL-Paris-Share-RW' -Members bdurand -Confirm:$false
```

## Les comptes

Les actions d'Utilisateurs et ordinateurs Active Directory sur un compte, écrites sur le contrôleur
de domaine d'où le domaine est lu, puis dans le journal d'audit ; un add-on peut les refuser.
`-Identity` est un nom unique, un nom de compte (`DOMAINE\nom` aussi), un nom d'utilisateur principal
ou un nom, ou les objets de `Get-HMADObject` et `Find-HMADObject`, par le pipeline.

| Commande | Fait |
|---|---|
| [`Disable-HMADAccount`](commands/disable-hmadaccount.md) `-Identity [-PassThru] [-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | désactive un utilisateur ou un ordinateur, comme Désactiver le compte |
| [`Enable-HMADAccount`](commands/enable-hmadaccount.md) `-Identity [-PassThru] [-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | active un utilisateur ou un ordinateur, comme Activer le compte |
| [`Unlock-HMADAccount`](commands/unlock-hmadaccount.md) `-Identity [-PassThru] [-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | déverrouille un utilisateur verrouillé par ses échecs d'ouverture de session |
| [`Set-HMADAccountPassword`](commands/set-hmadaccountpassword.md) `-Identity -NewPassword \| -Generate [-Kind] [-ChangePasswordAtLogon] [-Unlock] [-PassThru] [-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | réinitialise le mot de passe d'un utilisateur, comme Réinitialiser le mot de passe : tapé, ou généré aussi long que sa stratégie (son PSO) le demande et donné une fois ; à changer à la prochaine ouverture de session, le compte déverrouillé |

```powershell
Disable-HMADAccount -Directory $Directory -Identity amartin
Set-HMADAccountPassword -Directory $Directory -Identity amartin -Generate -ChangePasswordAtLogon -Unlock
```

## Les mots de passe

| Commande | Fait |
|---|---|
| [`New-HMADPassword`](commands/new-hmadpassword.md) `[-Kind] [-Length] [-WordCount] [-NoSymbol] [-AccountName] [-Language] [-Count] [-AsSecureString] [-Directory]` | génère un mot de passe de caractères aléatoires ou une phrase de passe de mots (anglais ou français), qui respecte la complexité d'un domaine et la longueur minimale de sa stratégie de mot de passe, sans les noms du compte |
| [`Get-HMADDefaultPasswordPolicy`](commands/get-hmaddefaultpasswordpolicy.md) `[-Directory] [-Server] [-Credential] [-UseSsl]` | la stratégie de mot de passe du domaine (son objet domaine) : ce qui s'applique aux comptes auxquels aucun PSO ne s'applique |
| [`Get-HMADResultantPasswordPolicy`](commands/get-hmadresultantpasswordpolicy.md) `-Identity [-Directory] [-Server] [-Credential] [-UseSsl]` | quel PSO s'applique à un utilisateur, et pourquoi pas les autres, comme « Afficher les paramètres de mot de passe résultants » du Centre d'administration Active Directory ; le contrôleur de domaine a le dernier mot (msDS-ResultantPSO) |

Avec `-Identity`, `New-HMADPassword` donne un mot de passe au moins aussi long que le PSO du compte
le demande : le générateur de la console fait de même pour une réinitialisation ou un nouveau compte.

```powershell
Get-HMADResultantPasswordPolicy -Directory $Directory -Identity amartin
New-HMADPassword -Directory $Directory -Identity amartin
```

## Les stratégies de mot de passe affinées

Les objets de paramètres de mot de passe (PSO) du domaine, comme le Centre d'administration Active
Directory les gère : des objets msDS-PasswordSettings de `CN=Password Settings Container,CN=System`,
sur des contrôleurs de domaine Windows comme Samba AD (4.9 et ultérieur). Une modification est écrite
sur le contrôleur de domaine depuis lequel le domaine est lu, puis dans le journal d'audit ; un
add-on peut la refuser. Une valeur n'est modifiée que si le domaine a toujours celle qui a été lue :
un PSO qu'une autre console a modifié entre-temps est refusé. Par défaut, seuls les administrateurs
du domaine lisent et modifient les PSO.

| Commande | Fait |
|---|---|
| [`Show-PSOManagerAvalonia`](commands/show-psomanageravalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-View] [-Identity] [-Language]` | ouvre la console des PSO, comme le Centre d'administration Active Directory : Paramètres de mot de passe (les PSO, Nouveau, Propriétés, Supprimer dans le menu d'un clic droit) et Paramètres de mot de passe résultants |
| [`Get-HMADFineGrainedPasswordPolicy`](commands/get-hmadfinegrainedpasswordpolicy.md) `[[-Name]] [-Directory] [-Server] [-Credential] [-UseSsl]` | les PSO, par ordre de priorité, avec leurs paramètres et les utilisateurs et groupes auxquels ils s'appliquent directement |
| [`New-HMADFineGrainedPasswordPolicy`](commands/new-hmadfinegrainedpasswordpolicy.md) `-Name -Precedence [-MinPasswordLength] [-PasswordHistoryCount] [-ComplexityEnabled] [-ReversibleEncryptionEnabled] [-MinPasswordAge] [-MaxPasswordAge] [-LockoutThreshold] [-LockoutDuration] [-LockoutObservationWindow] [-Description] [-ProtectedFromAccidentalDeletion] [-AppliesTo]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | crée un PSO, avec les paramètres du Centre d'administration par défaut (protégé contre la suppression accidentelle) |
| [`Set-HMADFineGrainedPasswordPolicy`](commands/set-hmadfinegrainedpasswordpolicy.md) `-Name [-NewName] [-Precedence] [-MinPasswordLength] [-PasswordHistoryCount] [-ComplexityEnabled] [-ReversibleEncryptionEnabled] [-MinPasswordAge] [-MaxPasswordAge] [-LockoutThreshold] [-LockoutDuration] [-LockoutObservationWindow] [-Description] [-ProtectedFromAccidentalDeletion]` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | modifie, renomme, protège un PSO : seulement les paramètres donnés |
| [`Remove-HMADFineGrainedPasswordPolicy`](commands/remove-hmadfinegrainedpasswordpolicy.md) `-Name` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | supprime un PSO ; un PSO protégé contre la suppression accidentelle est gardé ; demande confirmation |
| [`Add-HMADFineGrainedPasswordPolicySubject`](commands/add-hmadfinegrainedpasswordpolicysubject.md) `-Name -Subject` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | applique un PSO à des utilisateurs et des groupes (S'applique directement à) |
| [`Remove-HMADFineGrainedPasswordPolicySubject`](commands/remove-hmadfinegrainedpasswordpolicysubject.md) `-Name -Subject` `[-Directory] [-Server] [-Credential] [-UseSsl] [-WhatIf] [-Confirm]` | cesse de l'appliquer |

Une durée est un `TimeSpan` (`180.00:00:00` vaut 180 jours) ; un `MaxPasswordAge` de zéro signifie
que les mots de passe n'expirent jamais, un `LockoutDuration` de zéro que le compte reste verrouillé
jusqu'à ce qu'un administrateur le déverrouille.

```powershell
New-HMADFineGrainedPasswordPolicy -Directory $Directory -Name 'PSO - Tier 1 Admins' -Precedence 20 -MinPasswordLength 16 -MaxPasswordAge 180.00:00:00 -LockoutThreshold 10 -AppliesTo 'GG-Tier1-Admins'
Set-HMADFineGrainedPasswordPolicy -Directory $Directory -Name 'PSO - Tier 1 Admins' -MinPasswordLength 18
Add-HMADFineGrainedPasswordPolicySubject -Directory $Directory -Name 'PSO - Tier 1 Admins' -Subject 'adm-t1-bdurand'
```

## LAPS

Le mot de passe de l'administrateur local des ordinateurs, tel que LAPS le garde dans l'annuaire :
Windows LAPS (`msLAPS-Password`, chiffré dans `msLAPS-EncryptedPassword`) et l'ancien LAPS de
Microsoft (`ms-Mcs-AdmPwd`). Les mots de passe sont des attributs confidentiels : seuls les comptes
qui en ont le droit les lisent, et chaque lecture qui donne un mot de passe va dans le journal
d'audit, jamais le mot de passe. L'expiration d'un ordinateur est lue avec lui (`LapsKind`,
`LapsExpirationTime` de `Get-HMADObject`).

Un mot de passe chiffré est déchiffré quand le compte fait partie des lecteurs que nomme la stratégie
de Windows LAPS : sous Windows par le système, sous Linux par HMAD avec la clé que donne le contrôleur
de domaine (le service de distribution des clés de groupe, appelé avec les bindings Python de Samba,
`python3-samba`, et le ticket Kerberos de la session). Seuls les contrôleurs de domaine Windows
servent cette clé : un domaine Samba AD n'a pas de mot de passe chiffré.

| Commande | Fait |
|---|---|
| [`Get-HMADLapsPassword`](commands/get-hmadlapspassword.md) `-Identity [-AsPlainText] [-IncludeHistory]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | le mot de passe LAPS d'ordinateurs : son compte, quand il a été posé, quand il expire, le mot de passe en SecureString (un texte avec `-AsPlainText`), un mot de passe chiffré déchiffré (ou une erreur qui dit pourquoi il ne l'est pas) ; avec `-IncludeHistory` les mots de passe gardés avant lui aussi (Windows LAPS chiffré) |
| [`Set-HMADLapsPasswordExpiration`](commands/set-hmadlapspasswordexpiration.md) `-Identity [-WhenEffective] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | quand le mot de passe LAPS d'ordinateurs expire : maintenant par défaut, pour que l'ordinateur en pose un nouveau à son prochain cycle |

```powershell
Get-HMADLapsPassword -Directory $Directory -Identity PAR-WS-001 -AsPlainText
Set-HMADLapsPasswordExpiration -Directory $Directory -Identity PAR-WS-001
```

## Les autorisations

Qui peut faire quoi sur un objet, comme l'onglet Sécurité d'Utilisateurs et ordinateurs Active
Directory le montre (Paramètres de sécurité avancés) : son propriétaire, s'il hérite des
autorisations de son conteneur, et chaque entrée de sa DACL en mots. Les noms des classes,
attributs, jeux de propriétés, droits étendus et écritures validées sont lus une fois dans le schéma
et les droits étendus de la forêt, comme Utilisateurs et ordinateurs Active Directory les nomme ;
une entrée héritée indique le conteneur d'où elle vient.

Les modifications sont celles des Paramètres de sécurité avancés : une entrée posée sur l'objet
(celles qui refusent d'abord, le contrôleur de domaine recalculant celles dont ses descendants
héritent), un autre propriétaire, l'héritage des autorisations de son conteneur désactivé ou
réactivé. Chacune est d'abord soumise aux add-ons, puis écrite dans le journal d'audit (ID
d'événement 1151-1154), l'entrée en SDDL.

| Commande | Fait |
|---|---|
| [`Get-HMADObjectSecurity`](commands/get-hmadobjectsecurity.md) `-Identity` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les autorisations d'objets : leur propriétaire, s'ils héritent, leurs entrées (`Permissions`) : le compte, Autoriser ou Refuser, l'accès (Contrôle total, Lecture, Réinitialiser le mot de passe, Créer des objets Utilisateur...), ce à quoi elle s'applique, d'où vient une entrée héritée |
| [`Get-HMADObjectPermission`](commands/get-hmadobjectpermission.md) `-Identity [-Principal] [-Explicit]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les entrées des autorisations d'objets : celles de certains comptes (`-Principal`, caractères génériques), celles posées sur l'objet lui-même (`-Explicit`) |
| [`Add-HMADObjectPermission`](commands/add-hmadobjectpermission.md) `-Identity -Principal -Rights [-Type] [-ObjectType] [-AppliesTo] [-InheritedObjectType] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | une entrée posée sur des objets : un compte autorisé ou refusé des droits, pour une classe, un attribut, un jeu de propriétés, un droit étendu ou une écriture validée, sur l'objet, ses descendants ou ceux d'une classe |
| [`Remove-HMADObjectPermission`](commands/remove-hmadobjectpermission.md) `-InputObject` ou `-Identity -Principal [-Rights] [-Type] [-ObjectType] [-AppliesTo] [-InheritedObjectType]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | des entrées posées sur des objets supprimées : celles passées par `Get-HMADObjectPermission`, ou celles d'un compte qui correspondent ; jamais une entrée héritée |
| [`Set-HMADObjectOwner`](commands/set-hmadobjectowner.md) `-Identity -Owner [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | un autre propriétaire pour des objets |
| [`Disable-HMADObjectInheritance`](commands/disable-hmadobjectinheritance.md) `-Identity [-KeepInherited]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | les autorisations de leur conteneur ne s'appliquent plus à des objets : celles dont ils héritent gardées comme les leurs (`-KeepInherited`) ou supprimées |
| [`Enable-HMADObjectInheritance`](commands/enable-hmadobjectinheritance.md) `-Identity` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | les autorisations de leur conteneur s'appliquent de nouveau à des objets |

```powershell
(Get-HMADObjectSecurity -Directory $Directory -Identity 'OU=Users,OU=Paris,OU=Sites,DC=corp,DC=contoso,DC=com').Permissions |
    Format-Table Type, Principal, Access, AppliesTo, InheritedFrom
Get-HMADObjectPermission -Directory $Directory -Identity amartin -Principal 'GG-Paris-Helpdesk'
Add-HMADObjectPermission -Directory $Directory -Identity 'OU=Users,OU=Lyon,OU=Sites,DC=corp,DC=contoso,DC=com' -Principal 'GG-Paris-Helpdesk' `
    -Rights ControlAccess -ObjectType 'Reset Password' -AppliesTo Descendants -InheritedObjectType user
Get-HMADObjectPermission -Directory $Directory -Identity 'OU=Users,OU=Lyon,OU=Sites,DC=corp,DC=contoso,DC=com' -Principal 'GG-Paris-Helpdesk' -Explicit |
    Remove-HMADObjectPermission -Directory $Directory -WhatIf
```

## La délégation de contrôle

Le contrôle d'un conteneur délégué à des utilisateurs ou groupes pour des tâches courantes, comme
l'Assistant Délégation de contrôle d'Utilisateurs et ordinateurs Active Directory : chaque tâche
pose sur le conteneur les entrées que pose l'assistant de Windows ; les tâches de LAPS celles des
attributs de LAPS que le schéma a.

| Commande | Fait |
|---|---|
| [`Get-HMADDelegationTask`](commands/get-hmaddelegationtask.md) | les tâches : leur nom pour les commandes, leur texte, si elles sont de LAPS ou pour SELF |
| [`Grant-HMADDelegation`](commands/grant-hmaddelegation.md) `-Identity -Principal [-Task] [-Role] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | le contrôle de conteneurs délégué à des comptes pour des tâches ou des rôles |
| [`Revoke-HMADDelegation`](commands/revoke-hmaddelegation.md) `-Identity -Principal [-Task] [-Role]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | les entrées de tâches ou de rôles reprises à des comptes |
| [`Get-HMADDelegation`](commands/get-hmaddelegation.md) `-Identity [-Principal]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les tâches qu'un conteneur délègue, et à qui : accordées, ou partielles |
| [`Show-DelegationAvalonia`](commands/show-delegationavalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-View] [-Language]` | ouvre la console de la délégation : les rôles du domaine (Nouveau rôle, Modifier le rôle, Supprimer le rôle, Déléguer ce rôle) et qui détient quoi (Attribuer de nouveau les entrées manquantes, Retirer, Délégation de contrôle) |

```powershell
Grant-HMADDelegation -Directory $Directory -Identity 'OU=Users,OU=Lyon,OU=Sites,DC=corp,DC=contoso,DC=com' -Principal 'GG-Paris-Helpdesk' -Task ResetUserPasswords, UnlockUsers
Get-HMADDelegation -Directory $Directory -Identity 'OU=Users,OU=Lyon,OU=Sites,DC=corp,DC=contoso,DC=com'
```

### Les rôles

Un rôle, ce sont des tâches de l'assistant et des autorisations propres sous un nom, défini une fois
pour le domaine dans sa configuration (`Delegation.Roles`, la même pour chaque console), puis
attribué à des comptes sur des conteneurs. Les rôles que donnent les conteneurs sont relus dans
leurs entrées : un rôle dont toutes les entrées sont là est attribué ; un rôle dont une partie
seulement est là est partiel, c'est la dérive par rapport au rôle (modifié depuis qu'il a été
attribué, ou une entrée supprimée à la main).

| Commande | Fait |
|---|---|
| [`Get-HMADDelegationRole`](commands/get-hmaddelegationrole.md) `[-Name]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les rôles du domaine : leur nom, leur description, leurs tâches et leurs autorisations propres |
| [`New-HMADDelegationRole`](commands/new-hmaddelegationrole.md) `-Name [-Description] [-Task] [-Permission] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | un rôle défini dans la configuration du domaine |
| [`Set-HMADDelegationRole`](commands/set-hmaddelegationrole.md) `-Name [-NewName] [-Description] [-Task] [-Permission] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | un rôle modifié ou renommé |
| [`Remove-HMADDelegationRole`](commands/remove-hmaddelegationrole.md) `-Name` `[-Directory] [-Server] [-Credential] [-UseSsl]` `[-WhatIf] [-Confirm]` | un rôle supprimé de la configuration ; les conteneurs gardent ses entrées |
| [`Get-HMADRoleAssignment`](commands/get-hmadroleassignment.md) `[-Role] [-Principal] [-SearchBase]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | qui détient quel rôle, sur quel conteneur : attribué, ou partiel et combien d'entrées manquent |

```powershell
New-HMADDelegationRole -Name 'Support' -Description 'Mots de passe et déverrouillage' -Task ResetUserPasswords, UnlockUsers
Grant-HMADDelegation -Identity 'OU=Users,OU=Lyon,OU=Sites,DC=corp,DC=contoso,DC=com' -Principal 'GG-Lyon-Helpdesk' -Role 'Support'
Get-HMADRoleAssignment | Where-Object State -EQ 'Partial'
```

## DNS

Les zones intégrées à Active Directory et leurs enregistrements, lus en LDAP pour les domaines
Windows et Samba AD de la même façon : les zones des partitions DomainDnsZones et ForestDnsZones et
de `CN=MicrosoftDNS,CN=System`, les valeurs de `dnsRecord` de leurs nœuds ([MS-DNSP]). Écrits en LDAP
comme le serveur DNS les écrit : le numéro de série de la zone incrémenté à chaque changement, le nœud
d'un dernier enregistrement supprimé marqué supprimé (tombstone). Le serveur DNS de Samba AD répond
aussitôt ; celui de Windows quand il relit l'annuaire (toutes les 3 minutes par défaut) : un
avertissement le dit.

| Commande | Fait |
|---|---|
| [`Get-HMADDnsZone`](commands/get-hmaddnszone.md) `[-Name] [-All] [-FileBacked]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les zones : directes et inverses, où elles sont, leur type, leurs mises à jour dynamiques, le vieillissement de leurs enregistrements ; les indications de racine et les points d'approbation avec `-All` ; celles qu'un serveur DNS de Windows garde dans des fichiers avec `-FileBacked` |
| [`Get-HMADDnsRecord`](commands/get-hmaddnsrecord.md) `-Zone [-Name] [-Type]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les enregistrements d'une zone : leur nom, leur type, leurs données comme les montre la console DNS, leur TTL, leur horodatage (aucun : statique) |
| [`Add-HMADDnsRecord`](commands/add-hmaddnsrecord.md) `-Zone -Name -Type -Data [-Preference] [-Priority] [-Weight] [-Port] [-TimeToLive] [-AgeRecord] [-CreatePtr] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | ajoute un enregistrement : hôte (A, AAAA) et son pointeur, alias (CNAME), serveur de messagerie (MX), emplacement de service (SRV), texte (TXT), pointeur (PTR), serveur de noms (NS) ; un enregistrement déjà là, ou un alias qui partagerait son nom, refusé |
| [`Set-HMADDnsRecord`](commands/set-hmaddnsrecord.md) `-Record [-Data] [-Preference] [-Priority] [-Weight] [-Port] [-TimeToLive] [-AgeRecord] [-UpdatePtr] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | modifie un enregistrement d'un coup : seul ce qui est donné change ; le pointeur d'un hôte suit son adresse |
| [`Remove-HMADDnsRecord`](commands/remove-hmaddnsrecord.md) `-Record [-RemovePtr]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | supprime un enregistrement, et le pointeur d'un hôte |
| [`New-HMADDnsZone`](commands/new-hmaddnszone.md) `[-Name] [-NetworkId] [-Partition] [-DynamicUpdate] [-PrimaryServer] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | crée une zone principale intégrée à Active Directory, directe ou inverse (par son réseau), avec son SOA et son NS |
| [`Set-HMADDnsZone`](commands/set-hmaddnszone.md) `-Zone [-DynamicUpdate] [-AgingEnabled] [-NoRefreshInterval] [-RefreshInterval] [-PrimaryServer] [-ResponsiblePerson] [-Refresh] [-Retry] [-Expire] [-MinimumTimeToLive] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | modifie les propriétés d'une zone : ses mises à jour dynamiques, le vieillissement de ses enregistrements, son SOA |
| [`Remove-HMADDnsZone`](commands/remove-hmaddnszone.md) `-Zone [-Force]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | supprime une zone avec ses enregistrements ; la zone du domaine et `_msdcs` seulement avec `-Force` |
| [`Move-HMADDnsZone`](commands/move-hmaddnszone.md) `-Zone -Partition [-Force] [-IgnoreReplicationError] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | déplace une zone stockée dans Active Directory vers une autre partition (DomainDnsZones, ForestDnsZones, System) avec ses enregistrements et ses autorisations ; sous Windows et Samba AD |
| [`Convert-HMADDnsZone`](commands/convert-hmaddnszone.md) `-Zone [-ZoneFile] [-Partition] [-Force] [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | sort une zone principale d'Active Directory vers un fichier du serveur DNS, ou l'y remet ; un serveur DNS de Windows seulement |
| [`Repair-HMADDnsPartition`](commands/repair-hmaddnspartition.md) `[-Directory] [-Server] [-Credential] [-UseSsl]` | définit le domaine de référence des partitions DomainDnsZones et ForestDnsZones, que Samba n'écrit pas quand il crée un domaine, et sans lequel un contrôleur de domaine Windows y refuse les nouveaux noms |
| [`Show-DnsManagerAvalonia`](commands/show-dnsmanageravalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-Zone] [-Language]` | ouvre la console du DNS, comme le Gestionnaire DNS : l'arborescence des zones et de leurs dossiers, les enregistrements du nœud sélectionné |

```powershell
Get-HMADDnsZone | Format-Table Name, Kind, Partition, DynamicUpdate, AgingEnabled
Get-HMADDnsRecord -Zone corp.contoso.com -Type A, AAAA | Format-Table HostName, Data, TimeStamp
Add-HMADDnsRecord -Zone corp.contoso.com -Name www -Type A -Data 10.0.1.80 -CreatePtr
Get-HMADDnsRecord -Zone corp.contoso.com -Name www | Set-HMADDnsRecord -Data 10.0.1.81 -UpdatePtr
New-HMADDnsZone -NetworkId 10.0.2.0/24
Set-HMADDnsZone -Zone corp.contoso.com -AgingEnabled $true -NoRefreshInterval 168 -RefreshInterval 168
```

## Sites et services

La topologie de la réplication de la forêt, comme Sites et services Active Directory la montre, lue
en LDAP dans `CN=Sites` de la partition de configuration, pour les forêts Windows et Samba AD de la
même façon : les sites et leurs sous-réseaux, les transports intersites, les liens de sites et leurs
ponts, les serveurs des sites avec leurs NTDS Settings, et les connexions des contrôleurs de domaine.
Les plannings sont en UTC, comme l'annuaire les garde.

| Commande | Fait |
|---|---|
| [`Get-HMADReplicationSite`](commands/get-hmadreplicationsite.md) `[-Name]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les sites : leur description et leur emplacement, leurs sous-réseaux, serveurs et liens de sites, la mise en cache des groupes universels de leurs NTDS Site Settings |
| [`Get-HMADReplicationSubnet`](commands/get-hmadreplicationsubnet.md) `[-Name] [-Site]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les sous-réseaux et leur site, IPv4 d'abord, par adresse |
| [`Get-HMADReplicationTransport`](commands/get-hmadreplicationtransport.md) `[-Name]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les transports intersites IP et SMTP : s'ils relient tous leurs liens de sites, s'ils ignorent les plannings |
| [`Get-HMADReplicationSiteLink`](commands/get-hmadreplicationsitelink.md) `[-Name] [-Site] [-Transport]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les liens de sites : leurs sites, coût, intervalle de réplication, planning (UTC), notification des modifications |
| [`Get-HMADReplicationSiteLinkBridge`](commands/get-hmadreplicationsitelinkbridge.md) `[-Name] [-Transport]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les ponts de liens de sites et leurs liens |
| [`Get-HMADReplicationServer`](commands/get-hmadreplicationserver.md) `[-Name] [-Site]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les serveurs des sites : leur ordinateur, s'ils sont contrôleurs de domaine, catalogues globaux, en lecture seule, serveurs têtes de pont préférés |
| [`Get-HMADReplicationConnection`](commands/get-hmadreplicationconnection.md) `[-Name] [-ReplicatingServer] [-FromServer]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les connexions des contrôleurs de domaine : depuis lequel chacun réplique, son transport, créée par le KCC ou à la main, activée, son planning |
| [`Show-SitesAndServicesAvalonia`](commands/show-sitesandservicesavalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-Site] [-Language]` | ouvre la console des sites, comme Sites et services Active Directory : l'arbre des sites, transports, sous-réseaux et serveurs, ce que contient le nœud sélectionné |
| [`New-HMADReplicationSite`](commands/new-hmadreplicationsite.md) `-Name [-SiteLink] [-Description] [-Location]` | crée un site avec ses NTDS Site Settings et son conteneur Servers, dans les liens de sites donnés |
| [`Set-HMADReplicationSite`](commands/set-hmadreplicationsite.md) `-Identity [-NewName] [-Description] [-Location] [-UniversalGroupCaching] [-PassThru]` | modifie un site ; renommé, ses sous-réseaux, liens de sites et serveurs le suivent |
| [`Remove-HMADReplicationSite`](commands/remove-hmadreplicationsite.md) `-Identity` | supprime un site, retiré de ses liens de sites, ses sous-réseaux dans aucun site ; refusé tant qu'il a des contrôleurs de domaine |
| [`New-HMADReplicationSubnet`](commands/new-hmadreplicationsubnet.md) `-Name [-Site] [-Description] [-Location]` | crée un sous-réseau (IPv4 ou IPv6), dans un site ou dans aucun |
| [`Set-HMADReplicationSubnet`](commands/set-hmadreplicationsubnet.md) `-Identity [-Site] [-Description] [-Location] [-PassThru]` | modifie le site, la description, l'emplacement d'un sous-réseau |
| [`Remove-HMADReplicationSubnet`](commands/remove-hmadreplicationsubnet.md) `-Identity` | supprime un sous-réseau |
| [`New-HMADReplicationSiteLink`](commands/new-hmadreplicationsitelink.md) `-Name -Site [-Transport] [-Cost] [-ReplicationInterval] [-ChangeNotification] [-Schedule] [-Description]` | crée un lien entre deux sites au moins, son planning en UTC |
| [`Set-HMADReplicationSiteLink`](commands/set-hmadreplicationsitelink.md) `-Identity [-NewName] [-Site] [-Cost] [-ReplicationInterval] [-ChangeNotification] [-Schedule] [-Description] [-PassThru]` | modifie un lien de sites : ses sites, son coût, son intervalle, son planning, sa notification, son nom |
| [`Remove-HMADReplicationSiteLink`](commands/remove-hmadreplicationsitelink.md) `-Identity` | supprime un lien de sites, retiré de ses ponts |
| [`New-HMADReplicationSiteLinkBridge`](commands/new-hmadreplicationsitelinkbridge.md) `-Name -SiteLink [-Transport] [-Description]` | crée un pont entre deux liens de sites d'un transport au moins |
| [`Set-HMADReplicationSiteLinkBridge`](commands/set-hmadreplicationsitelinkbridge.md) `-Identity [-NewName] [-SiteLink] [-Description] [-PassThru]` | modifie les liens de sites, la description, le nom d'un pont |
| [`Remove-HMADReplicationSiteLinkBridge`](commands/remove-hmadreplicationsitelinkbridge.md) `-Identity` | supprime un pont, ses liens de sites gardés |
| [`Set-HMADReplicationTransport`](commands/set-hmadreplicationtransport.md) `-Identity [-BridgeAllSiteLinks] [-IgnoreSchedules] [-PassThru]` | indique si un transport relie tous ses liens de sites, s'il ignore leurs plannings |
| [`Set-HMADReplicationServer`](commands/set-hmadreplicationserver.md) `-Identity [-Description] [-GlobalCatalog] [-BridgeheadTransport] [-PassThru]` | fait d'un contrôleur de domaine un catalogue global ou non, un serveur tête de pont préféré |
| [`Move-HMADReplicationServer`](commands/move-hmadreplicationserver.md) `-Identity -Site [-PassThru]` | déplace un serveur vers un autre site, avec ses NTDS Settings et ses connexions |
| [`New-HMADReplicationConnection`](commands/new-hmadreplicationconnection.md) `-ReplicatingServer -FromServer [-Name] [-Enabled] [-Schedule] [-Description]` | crée une connexion à la main : un contrôleur de domaine réplique depuis un autre |
| [`Set-HMADReplicationConnection`](commands/set-hmadreplicationconnection.md) `-Identity [-ReplicatingServer] [-NewName] [-FromServer] [-Enabled] [-Schedule] [-Description] [-PassThru]` | modifie une connexion ; une connexion du KCC devient une connexion créée à la main |
| [`Remove-HMADReplicationConnection`](commands/remove-hmadreplicationconnection.md) `-Identity [-ReplicatingServer]` | supprime une connexion |
| [`Sync-HMADReplication`](commands/sync-hmadreplication.md) `[-DomainController] [-Source] [-Partition]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | force la réplication maintenant : chaque contrôleur de domaine depuis tous ses partenaires, ou ceux donnés ; un résultat par réplication |

```powershell
Get-HMADReplicationSite | Format-Table Name, Description, Subnets, Servers, SiteLinks
Get-HMADReplicationSubnet -Site Paris
Get-HMADReplicationSiteLink | Format-Table Name, Sites, Cost, ReplicationInterval, Schedule
Get-HMADReplicationConnection | Format-Table Server, FromServer, FromSite, Transport, IsGenerated
```

Les modifications sont d'abord soumises aux modules complémentaires, puis écrites dans le journal
d'audit (ID d'événement 1201-1219), et atteignent les autres contrôleurs de domaine par la
réplication de la partition de configuration :

```powershell
New-HMADReplicationSite -Name Marseille -SiteLink DEFAULTIPSITELINK
New-HMADReplicationSubnet -Name 10.0.4.0/24 -Site Marseille
New-HMADReplicationSiteLink -Name Lyon-Marseille -Site Lyon, Marseille -Cost 200 -ReplicationInterval 60 `
    -Schedule @{ hours = @(@{ days = 1..5; from = 7; to = 17; value = 0 }) }   # pas pendant les heures de travail (UTC)
Set-HMADReplicationServer -Identity DC02 -GlobalCatalog $true
```

## Éditeur de l'annuaire

Chaque entrée de la forêt, dans chaque contexte de nommage, comme ADSI Edit (adsiedit.msc) les
montre, en LDAP, pour les forêts Windows et Samba AD de la même façon : le domaine, Configuration,
Schéma et les partitions d'application (DomainDnsZones, ForestDnsZones). La console s'ouvre en
lecture seule ; Autoriser les modifications, dans son en-tête, la déverrouille pour la session, et le
schéma n'est jamais écrit.

| Commande | Fait |
|---|---|
| [`Get-HMADDirectoryEntry`](commands/get-hmaddirectoryentry.md) `-SearchBase [-Scope] [-Filter] [-Property]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | recherche les entrées de n'importe quel contexte de nommage (Default, Configuration, Schema, ou un DN) : leur nom, leur classe et leurs attributs, les octets en tableaux d'octets |
| [`Show-DirectoryEditorAvalonia`](commands/show-directoryeditoravalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-Path] [-Language]` | ouvre l'Éditeur de l'annuaire, comme ADSI Edit : l'arborescence des contextes de nommage, les enfants de l'entrée sélectionnée, l'Éditeur d'attributs et la Sécurité d'une entrée |

```powershell
Get-HMADDirectoryEntry -SearchBase Configuration -Scope OneLevel | Format-Table Name, ObjectClass
Get-HMADDirectoryEntry -SearchBase Schema -Scope OneLevel -Filter '(lDAPDisplayName=ms-Mcs-AdmPwd*)' -Property lDAPDisplayName, schemaIDGUID
Show-DirectoryEditorAvalonia -Path 'CN=Sites,CN=Configuration,DC=corp,DC=contoso,DC=com'
```

## DHCP

Les serveurs DHCP du domaine et de son réseau, comme la console DHCP de Windows les montre : leurs
étendues, la plage et les exclusions de chacune, ses réservations, ses baux, et les options du
serveur, d'une étendue, d'une réservation. Trois serveurs : le serveur DHCP de Windows Server par son
propre RPC ([MS-DHCPM] : dhcpsapi.dll sous Windows, le client RPC de Samba sous Linux, avec
l'identité de l'utilisateur), Kea par l'API REST de son agent de contrôle, ISC dhcpd par OMAPI et ses
fichiers (ses étendues et options lues dans `dhcpd.conf`, jamais écrit). Les serveurs Windows sont
ceux autorisés dans le domaine ; Kea et ISC dhcpd ceux que sa configuration nomme (`Dhcp.Servers`),
sans leurs secrets. Chaque changement est demandé aux add-ons du domaine et écrit dans son journal
d'audit.

| Commande | Fait |
|---|---|
| [`Get-HMADDhcpServer`](commands/get-hmaddhcpserver.md) `[-Name] [-ComputerName] [-KeaUri] [-KeaCredential] [-OmapiHost] [-OmapiPort] [-OmapiKey] [-ConfigurationPath] [-LeasesPath]` `[-Domain] [-Directory] [-Credential] [-UseSsl]` | les serveurs DHCP du domaine, ou un serveur par son adresse : Windows Server, Kea, ISC dhcpd |
| [`Get-HMADDhcpScope`](commands/get-hmaddhcpscope.md) `-DhcpServer [-ScopeId]` | les étendues d'un serveur : réseau, masque, nom, état, plage, exclusions, durée du bail |
| [`New-HMADDhcpScope`](commands/new-hmaddhcpscope.md) `-DhcpServer -ScopeId -SubnetMask -PrefixLength -StartRange -EndRange [-Name] [-Description] [-Exclusion] [-LeaseDuration] [-Inactive]` | crée une étendue, vérifiée d'abord (sa plage dans son réseau, ses exclusions dans sa plage) |
| [`Set-HMADDhcpScope`](commands/set-hmaddhcpscope.md) `-Scope [-Name] [-Description] [-State] [-StartRange] [-EndRange] [-Exclusion] [-LeaseDuration] [-PassThru]` | modifie une étendue : seul ce qui est donné change ; son réseau et son masque restent |
| [`Remove-HMADDhcpScope`](commands/remove-hmaddhcpscope.md) `-Scope` | supprime une étendue avec ses réservations, baux et options |
| [`Get-HMADDhcpReservation`](commands/get-hmaddhcpreservation.md) `-Scope [-IPAddress]` | les réservations d'une étendue : adresse, adresse MAC, nom, description |
| [`Add-HMADDhcpReservation`](commands/add-hmaddhcpreservation.md) `-Scope -IPAddress -ClientId -Lease [-Name] [-Description] [-Type]` | réserve une adresse pour un client, ou fait d'un bail une réservation |
| [`Set-HMADDhcpReservation`](commands/set-hmaddhcpreservation.md) `-Reservation [-IPAddress] [-ClientId] [-Name] [-Description] [-Type] [-PassThru]` | modifie une réservation |
| [`Remove-HMADDhcpReservation`](commands/remove-hmaddhcpreservation.md) `-Reservation` | supprime une réservation |
| [`Get-HMADDhcpLease`](commands/get-hmaddhcplease.md) `-Scope [-State]` | les baux d'une étendue : adresse, client, état, fin ; les réservations qu'aucun client ne tient |
| [`Remove-HMADDhcpLease`](commands/remove-hmaddhcplease.md) `-Lease` | supprime un bail : son adresse peut aller à un autre client |
| [`Get-HMADDhcpOption`](commands/get-hmaddhcpoption.md) `-DhcpServer -Scope -Reservation -Policy [-OptionId] [-PolicyName] [-VendorClass] [-UserClass]` | les options du serveur, d'une étendue, d'une réservation ou d'une stratégie ; celles d'une classe utilisateur ou fournisseur (Windows) |
| [`Set-HMADDhcpOption`](commands/set-hmaddhcpoption.md) `-DhcpServer -Scope -Reservation -Policy -OptionId -Value [-VendorClass] [-UserClass] [-PassThru]` | définit une option, ses valeurs vérifiées comme sa définition les veut ; d'une stratégie, d'une classe utilisateur ou fournisseur (Windows) |
| [`Remove-HMADDhcpOption`](commands/remove-hmaddhcpoption.md) `-Option` | supprime une option : les clients la reçoivent du niveau au-dessus |
| [`Get-HMADDhcpOptionDefinition`](commands/get-hmaddhcpoptiondefinition.md) `-DhcpServer [-OptionId] [-VendorClass] [-Custom]` | les définitions des options d'un serveur : les standard, celles de son administrateur, celles de ses classes fournisseur |
| [`Add-HMADDhcpOptionDefinition`](commands/add-hmaddhcpoptiondefinition.md) `-DhcpServer -OptionId -Name -Type [-Multiple] [-Description] [-VendorClass] [-RecordType] [-DefaultValue] [-PassThru]` | définit une option, comme Définir les options prédéfinies de la console DHCP de Windows ou `option-def` de Kea |
| [`Set-HMADDhcpOptionDefinition`](commands/set-hmaddhcpoptiondefinition.md) `-Definition [-Name] [-Description] [-DefaultValue] [-PassThru]` | modifie le nom, la description et la valeur par défaut d'une définition ; son code et son type restent |
| [`Remove-HMADDhcpOptionDefinition`](commands/remove-hmaddhcpoptiondefinition.md) `-Definition` | supprime la définition d'une option avec ses valeurs ; pas celle d'une option standard |
| [`Get-HMADDhcpClass`](commands/get-hmaddhcpclass.md) `-DhcpServer [-Name] [-Type]` | les classes utilisateur et fournisseur d'un serveur DHCP de Windows |
| [`Add-HMADDhcpClass`](commands/add-hmaddhcpclass.md) `-DhcpServer -Name -Type [-Data] [-DataHex] [-Description] [-PassThru]` | ajoute une classe utilisateur ou fournisseur : ce que ses clients envoient (option 77, option 60) |
| [`Set-HMADDhcpClass`](commands/set-hmaddhcpclass.md) `-Class [-Description] [-Data] [-DataHex] [-PassThru]` | modifie la description et les données d'une classe |
| [`Remove-HMADDhcpClass`](commands/remove-hmaddhcpclass.md) `-Class` | supprime une classe, pas une que nomme une stratégie |
| [`Get-HMADDhcpPolicy`](commands/get-hmaddhcppolicy.md) `-DhcpServer -Scope [-Name]` | les stratégies d'un serveur ou d'une étendue par leur rang ; les classes de clients de Kea, les classes d'ISC dhcpd |
| [`New-HMADDhcpPolicy`](commands/new-hmaddhcppolicy.md) `-DhcpServer -Scope -Name [-Condition] [-VendorClass] [-UserClass] [-MacAddress] [-ClientId] [-Fqdn] [-RelayAgent] [-CircuitId] [-RemoteId] [-SubscriberId] [-Description] [-Disabled] [-ProcessingOrder] [-Range] [-LeaseDuration] [-PassThru]` | crée une stratégie : ses conditions, ses plages dans son étendue, sa durée de bail |
| [`Set-HMADDhcpPolicy`](commands/set-hmaddhcppolicy.md) `-Policy [-NewName] [-Description] [-Enabled] [-ProcessingOrder] [-Condition] [-VendorClass] [-UserClass] [-MacAddress] [-ClientId] [-Fqdn] [-RelayAgent] [-CircuitId] [-RemoteId] [-SubscriberId] [-Range] [-LeaseDuration] [-PassThru]` | modifie une stratégie : une condition donnée remplace celle de son type |
| [`Remove-HMADDhcpPolicy`](commands/remove-hmaddhcppolicy.md) `-Policy` | supprime une stratégie avec ses options |
| [`Get-HMADDhcpAuthorizedServer`](commands/get-hmaddhcpauthorizedserver.md) `[-DnsName]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | les serveurs DHCP autorisés dans le domaine (`CN=NetServices` de la configuration de la forêt) |
| [`Add-HMADDhcpAuthorizedServer`](commands/add-hmaddhcpauthorizedserver.md) `-DnsName -IPAddress [-PassThru]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | autorise un serveur DHCP, comme `Add-DhcpServerInDC` |
| [`Remove-HMADDhcpAuthorizedServer`](commands/remove-hmaddhcpauthorizedserver.md) `-AuthorizedServer [-DnsName] [-IPAddress]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | retire l'autorisation d'un serveur DHCP |
| [`Register-HMADDhcpServer`](commands/register-hmaddhcpserver.md) `-Name -KeaUri [-UserName] -OmapiHost [-OmapiPort] [-KeyName] -ConfigurationPath [-LeasesPath]` `[-Directory] [-Server] [-Credential] [-UseSsl]` | ajoute un serveur Kea ou ISC dhcpd à la configuration du domaine, pour chaque console |
| [`Unregister-HMADDhcpServer`](commands/unregister-hmaddhcpserver.md) `-Name` `[-Directory] [-Server] [-Credential] [-UseSsl]` | l'en retire |
| [`Show-DhcpManagerAvalonia`](commands/show-dhcpmanageravalonia.md) `[-Server] [-Credential] [-UseSsl] [-Directory] [-DhcpServer] [-Language]` | ouvre la console du DHCP, comme la console DHCP de Windows : l'arborescence des serveurs, de leurs étendues et de leurs dossiers, ce que contient le nœud sélectionné |

```powershell
$dhcp = Get-HMADDhcpServer -ComputerName dhcp1.corp.contoso.com
$scope = $dhcp | New-HMADDhcpScope -ScopeId 10.0.4.0 -PrefixLength 24 -StartRange 10.0.4.50 -EndRange 10.0.4.250 -Name 'Lyon - Postes'
$scope | Set-HMADDhcpOption -OptionId 3 -Value 10.0.4.1
$scope | Get-HMADDhcpLease | Where-Object HostName -Like 'lyo-prn-*' | Add-HMADDhcpReservation
Get-HMADDhcpServer -KeaUri http://kea01.corp.contoso.com:8000/ -KeaCredential (Get-Credential kea-api) | Get-HMADDhcpScope
```

## Les noms de GroupPolicy et ActiveDirectory

Les commandes qui ont les noms, les paramètres et les objets des modules de Microsoft, pour les
scripts écrits pour eux, sous Windows et sous Linux, avec Active Directory et Samba AD. Ce que chacune
fait comme celle de Microsoft, et en quoi elle diffère : [GroupPolicy](compatibility-grouppolicy.md),
[ActiveDirectory](compatibility-activedirectory.md).

HMAD importé, `Get-ADUser` ou `New-GPO` est sa propre commande, même là où les modules de Microsoft
sont installés. Le nom du module devant la commande choisit : `ActiveDirectory\Get-ADUser`,
`GroupPolicy\New-GPO`, `HMAD\New-GPO`.

<!-- The names of Microsoft: written by CI/Update-CommandReference.ps1 -->

| Objet | Module de Microsoft | Commandes |
|---|---|---|
| `GPInheritance` | GroupPolicy | [`Get-GPInheritance`](commands/get-gpinheritance.md), [`Set-GPInheritance`](commands/set-gpinheritance.md) |
| `GPLink` | GroupPolicy | [`New-GPLink`](commands/new-gplink.md), [`Remove-GPLink`](commands/remove-gplink.md), [`Set-GPLink`](commands/set-gplink.md) |
| `GPO` | GroupPolicy | [`Backup-GPO`](commands/backup-gpo.md), [`Copy-GPO`](commands/copy-gpo.md), [`Get-GPO`](commands/get-gpo.md), [`Import-GPO`](commands/import-gpo.md), [`New-GPO`](commands/new-gpo.md), [`Remove-GPO`](commands/remove-gpo.md), [`Rename-GPO`](commands/rename-gpo.md), [`Restore-GPO`](commands/restore-gpo.md) |
| `GPOManagerAvalonia` | GroupPolicy | [`Show-GPOManagerAvalonia`](commands/show-gpomanageravalonia.md) |
| `GPOReport` | GroupPolicy | [`Get-GPOReport`](commands/get-gporeport.md) |
| `GPPermission` | GroupPolicy | [`Get-GPPermission`](commands/get-gppermission.md), [`Set-GPPermission`](commands/set-gppermission.md) |
| `GPPrefRegistryValue` | GroupPolicy | [`Get-GPPrefRegistryValue`](commands/get-gpprefregistryvalue.md), [`Remove-GPPrefRegistryValue`](commands/remove-gpprefregistryvalue.md), [`Set-GPPrefRegistryValue`](commands/set-gpprefregistryvalue.md) |
| `GPRegistryValue` | GroupPolicy | [`Get-GPRegistryValue`](commands/get-gpregistryvalue.md), [`Remove-GPRegistryValue`](commands/remove-gpregistryvalue.md), [`Set-GPRegistryValue`](commands/set-gpregistryvalue.md) |
| `GPResultantSetOfPolicy` | GroupPolicy | [`Get-GPResultantSetOfPolicy`](commands/get-gpresultantsetofpolicy.md) |
| `GPStarterGPO` | GroupPolicy | [`Get-GPStarterGPO`](commands/get-gpstartergpo.md), [`New-GPStarterGPO`](commands/new-gpstartergpo.md) |
| `GPUpdate` | GroupPolicy | [`Invoke-GPUpdate`](commands/invoke-gpupdate.md) |
| `ADAccount` | ActiveDirectory | [`Disable-ADAccount`](commands/disable-adaccount.md), [`Enable-ADAccount`](commands/enable-adaccount.md), [`Search-ADAccount`](commands/search-adaccount.md), [`Unlock-ADAccount`](commands/unlock-adaccount.md) |
| `ADAccountAuthorizationGroup` | ActiveDirectory | [`Get-ADAccountAuthorizationGroup`](commands/get-adaccountauthorizationgroup.md) |
| `ADAccountControl` | ActiveDirectory | [`Set-ADAccountControl`](commands/set-adaccountcontrol.md) |
| `ADAccountExpiration` | ActiveDirectory | [`Clear-ADAccountExpiration`](commands/clear-adaccountexpiration.md), [`Set-ADAccountExpiration`](commands/set-adaccountexpiration.md) |
| `ADAccountPassword` | ActiveDirectory | [`Set-ADAccountPassword`](commands/set-adaccountpassword.md) |
| `ADComputer` | ActiveDirectory | [`Get-ADComputer`](commands/get-adcomputer.md), [`New-ADComputer`](commands/new-adcomputer.md), [`Remove-ADComputer`](commands/remove-adcomputer.md), [`Set-ADComputer`](commands/set-adcomputer.md) |
| `ADComputerServiceAccount` | ActiveDirectory | [`Get-ADComputerServiceAccount`](commands/get-adcomputerserviceaccount.md) |
| `ADDefaultDomainPasswordPolicy` | ActiveDirectory | [`Get-ADDefaultDomainPasswordPolicy`](commands/get-addefaultdomainpasswordpolicy.md), [`Set-ADDefaultDomainPasswordPolicy`](commands/set-addefaultdomainpasswordpolicy.md) |
| `ADDirectoryServer` | ActiveDirectory | [`Move-ADDirectoryServer`](commands/move-addirectoryserver.md) |
| `ADDomain` | ActiveDirectory | [`Get-ADDomain`](commands/get-addomain.md) |
| `ADDomainController` | ActiveDirectory | [`Get-ADDomainController`](commands/get-addomaincontroller.md) |
| `ADDomainControllerPasswordReplicationPolicy` | ActiveDirectory | [`Get-ADDomainControllerPasswordReplicationPolicy`](commands/get-addomaincontrollerpasswordreplicationpolicy.md) |
| `ADFineGrainedPasswordPolicy` | ActiveDirectory | [`Get-ADFineGrainedPasswordPolicy`](commands/get-adfinegrainedpasswordpolicy.md), [`New-ADFineGrainedPasswordPolicy`](commands/new-adfinegrainedpasswordpolicy.md), [`Remove-ADFineGrainedPasswordPolicy`](commands/remove-adfinegrainedpasswordpolicy.md), [`Set-ADFineGrainedPasswordPolicy`](commands/set-adfinegrainedpasswordpolicy.md) |
| `ADFineGrainedPasswordPolicySubject` | ActiveDirectory | [`Add-ADFineGrainedPasswordPolicySubject`](commands/add-adfinegrainedpasswordpolicysubject.md), [`Get-ADFineGrainedPasswordPolicySubject`](commands/get-adfinegrainedpasswordpolicysubject.md), [`Remove-ADFineGrainedPasswordPolicySubject`](commands/remove-adfinegrainedpasswordpolicysubject.md) |
| `ADForest` | ActiveDirectory | [`Get-ADForest`](commands/get-adforest.md) |
| `ADGroup` | ActiveDirectory | [`Get-ADGroup`](commands/get-adgroup.md), [`New-ADGroup`](commands/new-adgroup.md), [`Remove-ADGroup`](commands/remove-adgroup.md), [`Set-ADGroup`](commands/set-adgroup.md) |
| `ADGroupMember` | ActiveDirectory | [`Add-ADGroupMember`](commands/add-adgroupmember.md), [`Get-ADGroupMember`](commands/get-adgroupmember.md), [`Remove-ADGroupMember`](commands/remove-adgroupmember.md) |
| `ADObject` | ActiveDirectory | [`Get-ADObject`](commands/get-adobject.md), [`Move-ADObject`](commands/move-adobject.md), [`New-ADObject`](commands/new-adobject.md), [`Remove-ADObject`](commands/remove-adobject.md), [`Rename-ADObject`](commands/rename-adobject.md), [`Set-ADObject`](commands/set-adobject.md), [`Sync-ADObject`](commands/sync-adobject.md) |
| `ADOptionalFeature` | ActiveDirectory | [`Get-ADOptionalFeature`](commands/get-adoptionalfeature.md) |
| `ADOrganizationalUnit` | ActiveDirectory | [`Get-ADOrganizationalUnit`](commands/get-adorganizationalunit.md), [`New-ADOrganizationalUnit`](commands/new-adorganizationalunit.md), [`Remove-ADOrganizationalUnit`](commands/remove-adorganizationalunit.md), [`Set-ADOrganizationalUnit`](commands/set-adorganizationalunit.md) |
| `ADPrincipalGroupMembership` | ActiveDirectory | [`Add-ADPrincipalGroupMembership`](commands/add-adprincipalgroupmembership.md), [`Get-ADPrincipalGroupMembership`](commands/get-adprincipalgroupmembership.md), [`Remove-ADPrincipalGroupMembership`](commands/remove-adprincipalgroupmembership.md) |
| `ADReplicationConnection` | ActiveDirectory | [`Get-ADReplicationConnection`](commands/get-adreplicationconnection.md), [`Set-ADReplicationConnection`](commands/set-adreplicationconnection.md) |
| `ADReplicationPartnerMetadata` | ActiveDirectory | [`Get-ADReplicationPartnerMetadata`](commands/get-adreplicationpartnermetadata.md) |
| `ADReplicationSite` | ActiveDirectory | [`Get-ADReplicationSite`](commands/get-adreplicationsite.md), [`New-ADReplicationSite`](commands/new-adreplicationsite.md), [`Remove-ADReplicationSite`](commands/remove-adreplicationsite.md), [`Set-ADReplicationSite`](commands/set-adreplicationsite.md) |
| `ADReplicationSiteLink` | ActiveDirectory | [`Get-ADReplicationSiteLink`](commands/get-adreplicationsitelink.md), [`New-ADReplicationSiteLink`](commands/new-adreplicationsitelink.md), [`Remove-ADReplicationSiteLink`](commands/remove-adreplicationsitelink.md), [`Set-ADReplicationSiteLink`](commands/set-adreplicationsitelink.md) |
| `ADReplicationSiteLinkBridge` | ActiveDirectory | [`Get-ADReplicationSiteLinkBridge`](commands/get-adreplicationsitelinkbridge.md), [`New-ADReplicationSiteLinkBridge`](commands/new-adreplicationsitelinkbridge.md), [`Remove-ADReplicationSiteLinkBridge`](commands/remove-adreplicationsitelinkbridge.md), [`Set-ADReplicationSiteLinkBridge`](commands/set-adreplicationsitelinkbridge.md) |
| `ADReplicationSubnet` | ActiveDirectory | [`Get-ADReplicationSubnet`](commands/get-adreplicationsubnet.md), [`New-ADReplicationSubnet`](commands/new-adreplicationsubnet.md), [`Remove-ADReplicationSubnet`](commands/remove-adreplicationsubnet.md), [`Set-ADReplicationSubnet`](commands/set-adreplicationsubnet.md) |
| `ADReplicationUpToDatenessVectorTable` | ActiveDirectory | [`Get-ADReplicationUpToDatenessVectorTable`](commands/get-adreplicationuptodatenessvectortable.md) |
| `ADRootDSE` | ActiveDirectory | [`Get-ADRootDSE`](commands/get-adrootdse.md) |
| `ADServiceAccount` | ActiveDirectory | [`Get-ADServiceAccount`](commands/get-adserviceaccount.md) |
| `ADTrust` | ActiveDirectory | [`Get-ADTrust`](commands/get-adtrust.md) |
| `ADUser` | ActiveDirectory | [`Get-ADUser`](commands/get-aduser.md), [`New-ADUser`](commands/new-aduser.md), [`Remove-ADUser`](commands/remove-aduser.md), [`Set-ADUser`](commands/set-aduser.md) |
| `ADUserResultantPasswordPolicy` | ActiveDirectory | [`Get-ADUserResultantPasswordPolicy`](commands/get-aduserresultantpasswordpolicy.md) |

<!-- End of the names of Microsoft -->

## Ce qu'elles renvoient

| Type | Venant de | Propriétés principales |
|---|---|---|
| `GPOToolsDirectory` | `Get-HMADDirectory`, `Import-HMADDirectory` | `DomainName`, `Domain`, `Gpos`, `Account`, `CanCreateGpo`, `Workflow` |
| `GPOToolsGpo` | `.Gpos`, `New-HMADGpo` | `DisplayName`, `Id`, `Version`, `Flags`, `SecurityFiltering`, `DeniedTo`, `CanEdit`, `Owner`, `ApprovalState`, `RemovedAtApproval`, `WmiFilterId` |
| `PSGPOTools.GpoReport` | `Get-HMADReport` | `DisplayName`, `Id`, `Status`, `Links`, `Permissions`, `Extensions`, `Computer`, `User`, `NotInterpreted` |
| `PSGPOTools.Permission` | `Get-HMADPermission`, `Set-HMADPermission` | `GpoName`, `GpoId`, `Trustee`, `Sid`, `Permission`, `Inherited`, `Denied` |
| `PSGPOTools.Backup` | `Backup-HMADGpo`, `Get-HMADBackup` | `Path`, `Id`, `DisplayName`, `BackedUp`, `BackedUpBy`, `Modified`, `Comment`, `Labels`, `Files` |
| `PSGPOTools.SettingChange` | `Compare-HMADBackup`, `Get-HMADDrift` | `Change`, `Scope`, `Path`, `Name`, `Before`, `After` |
| `GPOToolsPolicyRuleSet` | `Get-HMADPolicyRuleSet` | `Name`, `Path`, `Rules`, `Extensions`, `GetPolicyNames()` |
| `PSGPOTools.PolicyRuleComparison` | `Compare-HMADPolicyRuleSet` | `Scope`, `Path`, `Name`, `Option`, une propriété par jeu, `Conflict`, `Difference`, `PolicyType`, `Group`, `Setting`, `Explain`, `Cells` |
| `PSGPOTools.Drift` | `Get-HMADDrift` | `DisplayName`, `State`, `Approved`, `ApprovedBy`, `Changes` |
| `PSGPOTools.HealthFinding` | `Test-HMADHealth` | `Severity`, `Check`, `Target`, `Id`, `DomainController`, `Detail` |
| `PSGPOTools.PostureFinding` | `Test-HMADSecurityPosture` | `Severity`, `Check`, `Target`, `Principal`, `Detail` |
| `PSGPOTools.GpoInheritance` | `Get-HMADInheritance` | `Name`, `ContainerType`, `Path`, `GpoInheritanceBlocked`, `GpoLinks`, `InheritedGpoLinks` |
| `PSGPOTools.ReplicationStatus` | `Get-HMADReplicationStatus` | `DomainController`, `IsBaseline`, `DisplayName`, `Id`, `State`, `DirectoryVersion`, `SysvolVersion`, `BaselineVersion`, `Detail` |
| `PSGPOTools.Restore` | `Restore-HMADGpo` | `DisplayName`, `Id`, `Version`, `BackupBefore`, `CreatedAgain`, `Linked`, `Problems` |
| `PSGPOTools.RemovedBackup` | `Remove-HMADBackup` | `DisplayName`, `Id`, `Backups`, `Templates`, `Path` |
| `PSGPOTools.Link` | `New-HMADLink`, `Set-HMADLink` | `DisplayName`, `Target`, `Order`, `Enabled`, `Enforced` |
| `PSGPOTools.AuditEntry` | `Get-HMADAuditLog` | `Time`, `Account`, `Computer`, `Server`, `Action`, `Target`, `GpoName`, `GpoId`, `Module`, `Details` |
| `PSGPOTools.WmiFilter` | `Get-HMADWmiFilter`, `New-HMADWmiFilter`, `Set-HMADWmiFilter` | `Name`, `Id`, `Description`, `Queries`, `Gpos`, `DistinguishedName` |
| `PSGPOTools.Approval` | `Approve-HMADGpo` | `DisplayName`, `Owner`, `CreatedBy`, `CreatorRights`, `AppliedBy`, `DeniedTo`, `GroupsCreated`, `RemovedPermissions`, `Backup` |
| `GPOToolsLdapDirectory` | `Get-HMADDirectory` | celles de `GPOToolsDirectory`, et `Server`, `ServerType`, `ServerVersion`, `PdcEmulator` |
| `GPOToolsContainer` | `.GetRootContainer()`, `.Children` | `Name`, `DistinguishedName`, `Kind`, `Description`, `IsAdvanced`, `CreatableClasses`, `Children`, `Parent` |
| `GPOToolsObject` | `Get-HMADObject`, `.GetObjects()` | `Name`, `DistinguishedName`, `ObjectClass`, `Description`, `ObjectGuid`, `ObjectSid`, `WhenCreated`, `WhenChanged`, `IsAdvanced` |
| `GPOToolsUser` | `Get-HMADObject` | celles de `GPOToolsObject`, et `SamAccountName`, `UserPrincipalName`, `DisplayName`, `GivenName`, `Surname`, `Mail`, `IsDisabled`, `PasswordNeverExpires`, `LockoutTime`, `LastLogon`, `PasswordLastSet`, `AccountExpires`, `MemberOf` |
| `GPOToolsGroup` | `Get-HMADObject` | celles de `GPOToolsObject`, et `SamAccountName`, `Scope` (`DomainLocal`, `Global`, `Universal`), `IsSecurity`, `IsBuiltin`, `Mail`, `ManagedBy`, `MemberOf` |
| `GPOToolsComputer` | `Get-HMADObject` | celles de `GPOToolsObject`, et `SamAccountName`, `DnsHostName`, `OperatingSystem`, `OperatingSystemVersion`, `IsDisabled`, `IsDomainController`, `IsReadOnlyDomainController`, `LastLogon`, `MemberOf` |
| `GPOToolsContact` | `Get-HMADObject` | celles de `GPOToolsObject`, et `DisplayName`, `GivenName`, `Surname`, `Mail`, `MemberOf` |
| `PSGPOTools.AuditShareFolder` | `Initialize-HMADAuditShare` | `Path`, `Writers`, `Readers`, `Sddl` |
| `PSGPOTools.AuditImport` | `Import-HMADAuditLog` | `File`, `Tier`, `Account`, `Computer`, `Changes` |
| `PSGPOTools.AuditRetention` | `Invoke-HMADAuditRetention` | `Module`, `Month`, `Files`, `Archive` |
| `PSGPOTools.AddOn` | `Register-HMADAddOn` | `Name`, `Edition`, `Version`, `Contract`, `State`, `Reason`, `Path` |
| `PSGPOTools.Update` | `Test-HMADUpdate` | `Name`, `InstalledVersion`, `LatestVersion`, `UpdateAvailable`, `Published`, `UpdateCommand`, `AddOns`, `Package` |
| `PSGPOTools.EventSource` | `Register-HMADEventSource` | `Source`, `Log`, `Created` |
| `GPOToolsDnsZone` | `Get-HMADDnsZone` | `Name`, `DistinguishedName`, `Partition` (`Domain`, `Forest`, `Legacy`), `Kind` (`Forward`, `Reverse`, `RootHints`, `TrustAnchors`), `ZoneType`, `DynamicUpdate`, `AgingEnabled`, `NoRefreshInterval`, `RefreshInterval`, `ScavengingServers` |
| `GPOToolsDnsRecord` | `Get-HMADDnsRecord` | `Zone`, `Name`, `HostName`, `Type`, `Data`, `TimeToLive`, `TimeStamp`, `Address`, `Target`, `Preference`, `Priority`, `Weight`, `Port`, `Text`, et pour le SOA `SerialNumber`, `PrimaryServer`, `ResponsiblePerson`, `Refresh`, `Retry`, `Expire`, `MinimumTimeToLive` |
| `GPOToolsDelegationRole` | `Get-HMADDelegationRole` | `Name`, `Description`, `Tasks`, `Permissions`, `Source` |
| `GPOToolsRoleAssignment` | `Get-HMADRoleAssignment`, `Grant-HMADDelegation -Role -PassThru` | `Role`, `Principal`, `Sid`, `DistinguishedName`, `State` (`Granted`, `Partial`), `Missing` |
| `PSCustomObject` | `Get-HMADConfiguration` | `DefaultPath`, `Domain`, `DomainPath`, `DomainFileExists`, `Problem`, `Configuration` |
