<?php

namespace App\Entity;

use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Delete;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use ApiPlatform\Metadata\Patch;
use ApiPlatform\Metadata\Post;
use ApiPlatform\Metadata\Put;
use App\Repository\ForumRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

#[ApiResource()]
#[ORM\Entity(repositoryClass: ForumRepository::class)]
class Forum
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 50)]
    private ?string $nom = null;

    #[ORM\Column(length: 255)]
    private ?string $description = null;

    #[ORM\Column]
    private ?\DateTime $date_creation = null;

    /**
     * @var Collection<int, SForum>
     */
    #[ORM\OneToMany(targetEntity : SForum::class, mappedBy: 'forum')]
    private Collection $sForums;

    public function __construct()
    {
        $this->sForums = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getNom(): ?string
    {
        return $this->nom;
    }

    public function setNom(string $nom): static
    {
        $this->nom = $nom;

        return $this;
    }

    public function getDescription(): ?string
    {
        return $this->description;
    }

    public function setDescription(string $description): static
    {
        $this->description = $description;

        return $this;
    }

    public function getDateCreation(): ?\DateTime
    {
        return $this->date_creation;
    }

    public function setDateCreation(\DateTime $date_creation): static
    {
        $this->date_creation = $date_creation;

        return $this;
    }

    /**
     * @return Collection<int, SForum>
     */
    public function getSForums(): Collection
    {
        return $this->sForums;
    }

    public function addSForum(SForum $sForum): static
    {
        if (!$this->sForums->contains($sForum)) {
            $this->sForums->add($sForum);
            $sForum->setForum($this);
        }

        return $this;
    }

    public function removeSForum(SForum $sForum): static
    {
        if ($this->sForums->removeElement($sForum)) {
            // set the owning side to null (unless already changed)
            if ($sForum->getForum() === $this) {
                $sForum->setForum(null);
            }
        }

        return $this;
    }
}
