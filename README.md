# README #

This is the bakusaiga gentoo overlay.

### How do I get set up? ###

Paste the following into /etc/layman/overlays/bakusaiga.xml:

```
#!xml

<?xml version="1.0" ?>
<repositories version="1.0">
        <repo priority="50" quality="experimental" status="unofficial">
                <name>bakusaiga</name>
                <description>Letonga"s bugfixes and unofficial ebuilds</description>
                <homepage>https://bitbucket.org/letonga/letonga-overlay</homepage>
                <owner>
                        <email>gletonai@gmail.com</email>
                </owner>
                <source type="git">ssh://git@bitbucket.org/letonga/bakusaiga.git</source>
        </repo>
</repositories>
```