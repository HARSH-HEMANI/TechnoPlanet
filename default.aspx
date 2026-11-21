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
                <img src="<%= ResolveUrl("~/images/rku-logo.png") %>" class="rku-logo" alt="RK University" />
                <span class="logo-divider">×</span>
                <img src="<%= ResolveUrl("~/images/technoplanet-logo.png") %>" class="tp-logo" alt="TechnoPlanet" />
            </div>


            <!-- Registration badge -->
            <div class="registration-badge">
                <span>• </span>Registration Open — October 1–10, 2026
            </div>

            <!-- Main heading -->

            <h1 class="hero-title">National Level Technical<br />
                Fest</h1>
            <h2 class="hero-year"><span>TechnoPlanet</span> 2026 </h2>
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
                <a href="Events.aspx" class="hero-btn primary">Explore Events →</a>
                <a href="UserRegister.aspx" class="hero-btn secondary">Register Now</a>
            </div>
        </div>
    </section>

    <!-- FEATURED EVENTS -->
    <section class="featured-section">
        <div class="featured-container">
            <!-- Section heading -->
            <div class="featured-header">
                <div class="featured-heading-group">
                    <h2 class="featured-title">Featured Events</h2>
                    <p class="featured-subtitle">Handpicked highlights from TechnoPlanet 2026</p>
                </div>
                <a href="Events.aspx" class="view-all-btn">View All Events</a>
            </div>

            <!-- Event cards -->
            <div class="event-grid">
                <!-- CODESTORM -->
                <article class="event-card">
                    <div class="event-image-wrapper">
                        <img src="<%= ResolveUrl("~/images/code2web.png") %>" alt="Code2Web event" class="event-image" />
                    </div>
                    <div class="event-card-body">
                        <h3 class="event-title">Code2Web 2026</h3>
                        <div class="event-info">
                            <p>Sep 15, 2026</p>
                            <p>Lab Block A</p>
                            <p>Prize Pool:<strong>₹15,000</strong></p>
                        </div>
                        <a href="Events.aspx" class="event-details-btn">View Details </a>
                    </div>
                </article>

                <!-- INNOVATETON -->
                <article class="event-card">
                    <div class="event-image-wrapper">
                        <img src="<%= ResolveUrl("~/images/mechnovate.png") %>" alt="Mechnovate event" class="event-image" />
                    </div>

                    <div class="event-card-body">
                        <h3 class="event-title">Mechnovate</h3>
                        <div class="event-info">
                            <p>Mar 16, 2025</p>
                            <p>Innovation Hub</p>
                            <p>Prize Pool: <strong>₹10,000</strong></p>
                        </div>
                        <a href="Events.aspx" class="event-details-btn">View Details</a>
                    </div>
                </article>

                <!-- ROBOWARS -->
                <article class="event-card">
                    <div class="event-image-wrapper">
                        <img src="<%= ResolveUrl("~/images/robofootball.png") %>" alt="RoboFootball event" class="event-image" />
                    </div>

                    <div class="event-card-body">
                        <h3 class="event-title">RoboFootball 5.0
                        </h3>
                        <div class="event-info">
                            <p>Mar 17, 2025</p>
                            <p>Workshop Area</p>
                            <p>Prize Pool:<strong>₹20,000</strong></p>
                        </div>
                        <a href="Events.aspx" class="event-details-btn">View Details</a>
                    </div>
                </article>
            </div>
        </div>
    </section>

    <!-- EVENT CATEGORIES SECTION -->

    <section class="categories-section">
        <div class="categories-container">
            <div class="categories-header">
                <h2>Event Categories</h2>
                <p>Find events that match your passion</p>
            </div>

            <div class="category-grid">

                <div class="category-card coding">

                    <div class="category-icon">
                        <i class="fa-solid fa-code"></i>
                    </div>
                    <h3>Coding</h3>
                    <span>4 Events</span>
                </div>

                <div class="category-card hackathon">

                    <div class="category-icon">
                        <i class="fa-solid fa-laptop-code"></i>
                    </div>
                    <h3>Hackathon</h3>
                    <span>2 Events</span>
                </div>

                <div class="category-card robotics">

                    <div class="category-icon">
                        <i class="fa-solid fa-robot"></i>
                    </div>
                    <h3>Robotics</h3>
                    <span>3 Events</span>
                </div>

                <div class="category-card aiml">
                    <div class="category-icon">
                        <i class="fa-solid fa-brain"></i>
                    </div>
                    <h3>AI/ML</h3>
                    <span>3 Events</span>
                </div>

                <div class="category-card workshop">
                    <div class="category-icon">
                        <i class="fa-solid fa-screwdriver-wrench"></i>
                    </div>
                    <h3>Workshop</h3>
                    <span>5 Events</span>
                </div>

                <div class="category-card gaming">
                    <div class="category-icon">
                        <i class="fa-solid fa-gamepad"></i>
                    </div>
                    <h3>Gaming</h3>
                    <span>2 Events</span>
                </div>

                <div class="category-card exhibition">
                    <div class="category-icon">
                        <i class="fa-solid fa-lightbulb"></i>
                    </div>
                    <h3>Project Exhibition</h3>
                    <span>2 Events</span>
                </div>
            </div>
        </div>
    </section>

    <!-- ABOUT TECHNOPLANET SECTION -->

    <section class="about-section">
        <div class="about-container">
            <!-- Image -->
            <div class="about-image-box">
                <img src="<%= ResolveUrl("~/images/about-technoplanet.png") %>" alt="TechnoPlanet Event" class="about-image" />
            </div>

            <!-- Content -->
            <div class="about-content">

                <span class="about-tag">About TechnoPlanet</span>

                <h2>India's Premier Student Tech Fest</h2>
                <p>
                    TechnoPlanet is a national-level technical
                festival organized by the Department of
                Information Technology. It brings together
                the brightest engineering minds from across
                India to compete, collaborate, and innovate.
                </p>

                <p>
                    From competitive coding to AI challenges,
                robotics to hackathons — TechnoPlanet offers
                24+ events designed to challenge and inspire
                students at every level.
                </p>

                <div class="about-stats">

                    <div class="stat-box">
                        <h3>2 Day</h3>
                        <span>of Events</span>
                    </div>

                    <div class="stat-box">
                        <h3>100%</h3>
                        <span>Free Entry</span>
                    </div>
                </div>
                <a href="About.aspx" class="learn-btn">Learn More →</a>
            </div>
        </div>

    </section>

    <!-- TESTIMONIAL SECTION -->

    <section class="testimonial-section">

        <div class="testimonial-container">

            <div class="testimonial-header">
                <h2>Student Testimonials</h2>
                <p>What participants say about TechnoPlanet</p>
            </div>

            <div class="testimonial-grid">

                <div class="testimonial-card">

                    <div class="stars">★★★★★</div>

                    <p>
                        "TechnoPlanet gave me the platform to showcase
                    my coding skills. Won the CodeStorm competition
                    and got an internship offer!"
               
                    </p>

                    <h4>Arjun Mehta</h4>
                    <span>VJTI Mumbai</span>

                </div>

                <div class="testimonial-card">

                    <div class="stars">★★★★★</div>

                    <p>
                        "The hackathon experience was incredible.
                    Our team built a real product in 6 hours.
                    The Q&A session made entry super smooth."
               
                    </p>

                    <h4>Priya Sharma</h4>
                    <span>NIT Surat</span>

                </div>

                <div class="testimonial-card">

                    <div class="stars">★★★★★</div>

                    <p>
                        "Loved the organized registration process
                    and real-time results feature is very convenient."
               
                    </p>

                    <h4>Rahul Patel</h4>
                    <span>IIIT Vadodara</span>

                </div>

            </div>

        </div>

    </section>
    <!-- ================= FAQ SECTION ================= -->

    <section class="faq-section">

        <div class="faq-container">

            <div class="faq-header">
                <h2>Frequently Asked Questions</h2>
            </div>

            <div class="faq-list">

                <div class="faq-item">
                    <h4>Q: Who can participate in TechnoPlanet?</h4>
                    <p>
                        Students from any recognized engineering college
                    pursuing B.Tech, B.E., M.Tech, or MCA can participate.
                    </p>
                </div>

                <div class="faq-item">
                    <h4>Q: Is online registration mandatory?</h4>
                    <p>
                        Yes, all participants must register online through
                    the portal before the registration deadline.
                    </p>
                </div>

                <div class="faq-item">
                    <h4>Q: How do team events work?</h4>
                    <p>
                        For team events, one member creates a team and shares
                    the invite code. Others join using that code.
                    </p>
                </div>

            </div>

            <div class="faq-button-wrapper">
                <a href="FAQ.aspx" class="faq-button">View All FAQs</a>
            </div>

        </div>

    </section>


    <!-- SPONSORS SECTION -->
<section class="sponsors-section">

    <div class="sponsors-container">

        <div class="sponsors-heading">
            <h2>Our Sponsors</h2>
        </div>

        <div class="sponsors-grid">

            <div class="sponsor-card">
                <span class="sponsor-name">TechCorp</span>
                <span class="sponsor-type">Title Sponsor</span>
            </div>

            <div class="sponsor-card">
                <span class="sponsor-name">InnovateLabs</span>
                <span class="sponsor-type">Gold Sponsor</span>
            </div>

            <div class="sponsor-card">
                <span class="sponsor-name">CodeHub</span>
                <span class="sponsor-type">Silver Sponsor</span>
            </div>

            <div class="sponsor-card">
                <span class="sponsor-name">DevSpace</span>
                <span class="sponsor-type">Silver Sponsor</span>
            </div>

            <div class="sponsor-card">
                <span class="sponsor-name">CloudPro</span>
                <span class="sponsor-type">Partner</span>
            </div>

            <div class="sponsor-card">
                <span class="sponsor-name">StartupX</span>
                <span class="sponsor-type">Partner</span>
            </div>

        </div>

    </div>

</section>


    <!-- ================= CTA SECTION ================= -->

    <section class="cta-section">

        <div class="cta-container">

            <h2>Ready to Compete?</h2>

            <p>
                Join thousands of students and make your mark at TechnoPlanet 2025.
            <br />
                Registration is free and closes March 10.
            </p>

            <div class="cta-buttons">

                <a href="UserRegister.aspx" class="cta-btn-primary">Register Now
                </a>

                <a href="Contact.aspx" class="cta-btn-secondary">Contact Us
                </a>

            </div>

        </div>

    </section>

</asp:Content>
