package com.example.Entity;

import jakarta.persistence.*;
import java.util.Date;

@Entity
@Table(name = "Favorites", uniqueConstraints = {
    @UniqueConstraint(columnNames = {"VideoId", "UserId"})
})
@NamedQueries({
    @NamedQuery(
        name = "Favorite.findUsersByVideoId",
        query = "SELECT f.user FROM Favorite f WHERE f.video.id = :vid"
    )
})
public class Favorite {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "UserId")
    private User user;

    @ManyToOne
    @JoinColumn(name = "VideoId")
    private Video video;

    @Temporal(TemporalType.DATE)
    private Date likeDate = new Date();

    public Favorite() {
    }

    public Favorite(Long id, User user, Video video, Date likeDate) {
        this.id = id;
        this.user = user;
        this.video = video;
        this.likeDate = likeDate;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Video getVideo() {
        return video;
    }

    public void setVideo(Video video) {
        this.video = video;
    }

    public Date getLikeDate() {
        return likeDate;
    }

    public void setLikeDate(Date likeDate) {
        this.likeDate = likeDate;
    }
}