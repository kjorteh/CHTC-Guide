# UW CHTC Guide for Beginners
### By Kjorte Harra
##### Last updated: November 2025

Simulation studies using more powerful computing resources such as CHTC are useful when many replications of some statistical process (e.g. comparing competing model performance, exploring how various parameter settings impact results, etc.) are needed that would otherwise be too complex and/or time-intensive to run locally on a single computer. Often, it’s necessary to repeat or replicate a simulation many times (100+) to ensure stability in your results. UW’s Center for High Throughput Computing (CHTC) via Condor can run complex simulations much more quickly than just using a single machine. 

This document serves as a brief guide to getting up and running with UW’s CHTC via Condor; specifically targeted to non-technical users who are unfamiliar with this type of computing. This guide is for the high-throughput computing (HTC) system, not the high-performance computing (HPC) system. HPC is more of a “supercomputer” used for individual but very complex jobs (e.g., a physicist simulating an entire galaxy). 

High throughput computing is useful when you have some simulation that isn’t terribly complicated that you wish to repeat many times over. With CHTC, you have access to computing power that can run multiple replications of your simulation at once. So instead of just using your personal computer to run a simulation 500 times, you can use CHTC to run many replications of your simulation at once. Imagine having 100+ computers in your office running an R script simultaneously. That’s basically how CHTC works! We use Condor to “talk” to the supercomputer system.

Before you can use Condor to run simulation studies, you’ll need to request an account. You’ll need to fill out a form and give their office basic information on who you are, what you’d want to do with their computers, and your advisor will likely need to sign off on it. They may want to meet with you face-to-face to talk a bit about your work as well. The folks there are super approachable and helpful figuring out your computing needs, so it’s okay if you don’t have your research or simulation needs 100% prepared already.

Once you have that set up, you’ll need to install a few programs to your computer. These instructions are for Windows PCs, so things may differ slightly for Mac/Linux. You may need to install Linux to your computer as well. 


First, let’s define so basic terminology used in this guide and beyond.

# Introduction

### Basic Terminology 

- **CHTC** : UW’s Center for High Throughput Computing, which is the organization that maintains the computers we use for simulations. HTC is useful for running many replications of a relatively undemanding task (most R simulations), HPC is useful for more complex simulations (e.g., a physicist simulating a galaxy). 

- **Condor**: or HTCondor, the job scheduler CHTC uses. Manages the execution of your simulations (e.g. via submitting a job, requesting disc space, etc.). 

- **Command line prompts**: text-based commands into a terminal (window), we use these to submit jobs, monitor progress, etc. 

- **Docker Image**: pre-packaged set of information that holds everything needed to run some software (e.g. an installation of R and the required packages). Most Docker images will essentially be a list of which R version you want and which packages you need to run your R code. See below for an example.

- **Docker Container**: a running instance of an image. 

- **Jobs**: the units of work submitted to Condor (e.g. running an R Script). If you want to do 100 replications of some simulated process in R, we would submit 100 jobs to Condor. 

Now that we have a basic of understanding of what CHTC is, let’s look at what computer software we need to use it. 

This guide is primarily targeted towards PC users, however there are some Mac guidance as well. However, many things will be very similar between the two. 

We need to install some programs to access CHTC and properly prepare to use it for simulations. 


## Computer Programs Needed

- **GlobalProtect (VPN)**, download instructions found here.
-     You need this because accessing Condor can only be done on the UW network, so if you want to run simulations off-campus you’ll need to connect to a VPN.

- **WinSCP (Windows only)**, download instructions found here.
-     This program allows you to more easily transfer files (e.g., your R script) onto Condor, and then save your simulation results back onto your own machine.
-     More information, including alternative programs, can be found here. 

- **Cyberduck (Mac or Windows)**, download instructions found here.
-     This program allows you to more easily transfer files (e.g., your R script) onto Condor, and then save your simulation results back onto your own machine.
-     More information, including alternative programs, can be found here. 

- **PuTTy**, download instructions found here.
-     Used to log in to Condor, where you use line commands to submit “jobs” (simulations), check the status of your simulations, etc.

- **Docker (optional, but likely needed),** download here. 
-     Docker is needed to create a container of the necessary software (e.g., R packages) so your simulations can run on CHTC.
-     If you are using R packages that use a different compiler than regular R (e.g. rstanarm or rjags, found in a lot of Bayes packages), you will need to use Docker to run your simulations on Condor. You’ll need to set up a free account. 

Once these programs are installed and running on your computer, you can now run your own simulations! 

CHTC has a basic tutorial for familiarizing yourself with the Condor workflow here. Their website has a lot of guides, including examples, to help you get started and troubleshoot. The steps to prepare for submitting simulations are as follows. 
