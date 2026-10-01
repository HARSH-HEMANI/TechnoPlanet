
<%@ Page Title="Home"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="default.aspx.cs"
    Inherits="TechnoPlanet._Default" %>

<asp:Content ID="HomeStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/home.css") %>"
          rel="stylesheet" />

</asp:Content>

<asp:Content ID="HomeContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

<!-- HERO SECTION -->

<section class="hero-section">

    <div class="hero-container">

        <!-- Logos -->
        <div class="hero-logos">

            <img src="<%= ResolveUrl("~/images/rku-logo.png") %>"
                 class="rku-logo"
                 alt="RK University" />


            <span class="logo-divider">
                ×
            </span>


            <img src="<%= ResolveUrl("~/images/technoplanet-logo.png") %>"
                 class="tp-logo"
                 alt="TechnoPlanet" />

        </div>


        <!-- Registration badge -->

        <div class="registration-badge">

            <span>
                •
            </span>

            Registration Open — October 1–10, 2026

        </div>



        <!-- Main heading -->

        <h1 class="hero-title">

            National Level Technical
            <br />
            Fest

        </h1>


        <h2 class="hero-year">

            <span>
                TechnoPlanet
            </span>
            2026

        </h2>



        <!-- Description -->

        <p class="hero-description">

            Where Innovation Meets Competition.
            Participate in 24+ technical events,
            compete with 2400+ students from 80+
            colleges, and showcase your skills
            at the biggest tech fest of the year.

        </p>



        <!-- Buttons -->

        <div class="hero-buttons">


            <a href="Events.aspx"
               class="hero-btn primary">

                Explore Events →
            
            </a>


            <a href="Register.aspx"
               class="hero-btn secondary">

                Register Now

            </a>


        </div>


    </div>

</section>

    <!-- FEATURED EVENTS -->
    <section class="featured-section">

        <div class="featured-container">

            <!-- Section heading -->
            <div class="featured-header">

                <div class="featured-heading-group">

                    <h2 class="featured-title">
                        Featured Events
                    </h2>

                    <p class="featured-subtitle">
                        Handpicked highlights from TechnoPlanet 2026
                    </p>

                </div>

                <a href="Events.aspx" class="view-all-btn">
                    View All Events
                </a>

            </div>

            <!-- Event cards -->
            <div class="event-grid">

                <!-- CODESTORM -->
                <article class="event-card">

                    <div class="event-image-wrapper">
                        <img src="<%= ResolveUrl("~/images/codestorm.png") %>"
                             alt="CodeStorm event"
                             class="event-image" />
                    </div>

                    <div class="event-card-body">

                        <h3 class="event-title">
                            CodeStorm 2026
                        </h3>

                        <div class="event-info">

                            <p>Sep 15, 2026</p>

                            <p>Lab Block A</p>

                            <p>
                                Prize Pool:
                                <strong>₹15,000</strong>
                            </p>

                        </div>

                        <a href="Events.aspx"
                           class="event-details-btn">
                            View Details
                        </a>

                    </div>

                </article>

                <!-- INNOVATETON -->
                <article class="event-card">

                    <div class="event-image-wrapper">
                        <img src="<%= ResolveUrl("~/images/innovateton.png") %>"
                             alt="InnovateTon event"
                             class="event-image" />
                    </div>

                    <div class="event-card-body">

                        <h3 class="event-title">
                            InnovateTon
                        </h3>

                        <div class="event-info">

                            <p>Mar 16, 2025</p>

                            <p>Innovation Hub</p>

                            <p>
                                Prize Pool:
                                <strong>₹10,000</strong>
                            </p>

                        </div>

                        <a href="Events.aspx"
                           class="event-details-btn">
                            View Details
                        </a>

                    </div>

                </article>

                <!-- ROBOWARS -->
                <article class="event-card">

                    <div class="event-image-wrapper">
                        <img src="<%= ResolveUrl("~/images/robowars.png") %>"
                             alt="RoboWars event"
                             class="event-image" />
                    </div>

                    <div class="event-card-body">

                        <h3 class="event-title">
                            RoboWars 5.0
                        </h3>

                        <div class="event-info">

                            <p>Mar 17, 2025</p>

                            <p>Workshop Area</p>

                            <p>
                                Prize Pool:
                                <strong>₹20,000</strong>
                            </p>

                        </div>

                        <a href="Events.aspx"
                           class="event-details-btn">
                            View Details
                        </a>

                    </div>

                </article>

            </div>

        </div>

    </section>

</asp:Content>