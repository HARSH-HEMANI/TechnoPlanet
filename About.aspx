
<%@ Page Title="About Us | TechnoPlanet 2026" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="TechnoPlanet.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    About Us | TechnoPlanet 2026
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="<%= ResolveUrl("~/content/about.css") %>" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

<div class="about-page">

    <!-- HERO -->
    <section class="about-hero">
        <span class="about-tag">About Us</span>

        <h1>About <span>TechnoPlanet</span> 2026</h1>

        <p>
            TechnoPlanet is the annual flagship technical festival of
            the Department of Information Technology, bringing the
            brightest engineering minds together for three days of
            competition, learning, and innovation.
        </p>
    </section>

    <div class="about-container">

        <!-- MISSION AND VISION -->
        <section class="mission-grid">

            <div class="mission-card">
                <h3>Our Mission</h3>
                <p>
                    To create a world-class platform where engineering
                    students discover their potential through challenges,
                    collaborative projects, and competitive events that
                    prepare them for real-world technology careers.
                </p>
            </div>

            <div class="mission-card vision">
                <h3>Our Vision</h3>
                <p>
                    To be the most impactful student-led technical
                    festival in the region that nurtures curious minds,
                    inspires innovation, and builds lifelong connections
                    between the next generation of technologists.
                </p>
            </div>

        </section>

        <!-- OBJECTIVES -->
        <section class="objectives-grid">

            <div class="objective-card">
                <h4>Foster Innovation</h4>
                <p>
                    Encourage creative thinking and problem-solving
                    among engineering students.
                </p>
            </div>

            <div class="objective-card">
                <h4>Build Networks</h4>
                <p>
                    Connect students across colleges to collaborate
                    and share knowledge.
                </p>
            </div>

            <div class="objective-card">
                <h4>Healthy Competition</h4>
                <p>
                    Provide a platform for students to test their
                    skills against peers.
                </p>
            </div>

            <div class="objective-card">
                <h4>Industry Exposure</h4>
                <p>
                    Bring students closer to real-world technology
                    challenges and industry experts.
                </p>
            </div>

        </section>

        <!-- WHY PARTICIPATE -->
        <section class="why-section">

            <div class="why-content">

                <h2>Why Participate?</h2>

                <p>
                    TechnoPlanet is more than a competition —
                    it is an experience that shapes careers.
                    Here's what you gain by participating:
                </p>

                <div class="benefit-list">

                    <div class="benefit-item">
                        <span>✓</span> National-level competition exposure
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> Winner certificates and cash prizes
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> Participation certificates for all
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> Networking with 2,400+ students
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> Industry exposure
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> Internship and placement opportunities
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> Fun and memorable experiences
                    </div>

                    <div class="benefit-item">
                        <span>✓</span> LinkedIn-worthy achievements
                    </div>

                </div>

                <a href="Events.aspx" class="about-btn">
                    Browse Events
                </a>

            </div>

            <div>
                <img src="<%= ResolveUrl("~/Images/about-team.jpg") %>"
                     alt="Students collaborating during a technical event"
                     class="why-image" />
            </div>

        </section>

        <!-- ORGANIZING COMMITTEE -->
        <section class="committee-section">

            <div class="section-heading">
                <h2>Organizing Committee</h2>
                <p>The team making TechnoPlanet 2026 happen</p>
            </div>

            <div class="committee-grid">

                <div class="committee-card">
                    <div class="committee-avatar">DP</div>
                    <h4>Dr. Priya Nair</h4>
                    <p>Faculty Coordinator</p>
                    <small>Head of Department, IT</small>
                </div>

                <div class="committee-card">
                    <div class="committee-avatar">RS</div>
                    <h4>Prof. Ramesh Shah</h4>
                    <p>Event Director</p>
                    <small>Faculty, Department of IT</small>
                </div>

                <div class="committee-card">
                    <div class="committee-avatar">AV</div>
                    <h4>Aditya Verma</h4>
                    <p>Student Coordinator</p>
                    <small>3rd Year, B.Tech IT</small>
                </div>

                <div class="committee-card">
                    <div class="committee-avatar">SP</div>
                    <h4>Sneha Patel</h4>
                    <p>Technical Lead</p>
                    <small>3rd Year, B.Tech IT</small>
                </div>

                <div class="committee-card">
                    <div class="committee-avatar">MH</div>
                    <h4>Karthik Menon</h4>
                    <p>Logistics Head</p>
                    <small>3rd Year, B.Tech IT</small>
                </div>

                <div class="committee-card">
                    <div class="committee-avatar">RS</div>
                    <h4>Riya Singh</h4>
                    <p>PR & Marketing</p>
                    <small>3rd Year, B.Tech IT</small>
                </div>

            </div>

        </section>

    </div>
</div>

</asp:Content>