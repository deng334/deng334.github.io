---
title: "From MRI to human motion: why I collaborate outside my main research"
description: "I thought I was done with MRI after my first paper, and done with human motion after PoseShield. I was wrong both times."
---

I like to collaborate on topics outside my main research, even when they seem unrelated to what I do. Two of my own projects taught me why.

## A shortcut that turned into a paper

In undergrad, I chose MRI images for a course project for a very practical reason. I didn't have much compute of my own to train on a large dataset. MRI datasets are small and their patterns are fairly simple, so I could finish the project quickly.

The results turned out much better than I expected. I kept working on it in grad school, and it became my first paper. Once it was published, I assumed I was done with MRI.

## MRI came back through a collaboration

Later, I started working with Dr. Jiaru Zhang on Mirrored Min-of-K training, a method for training models that predict several possible answers instead of just one. When we talked about where to apply it, I thought of medical images right away.

Medical image segmentation is naturally ambiguous. When several doctors outline the same scan, they often disagree on where a boundary is, or even on whether something is there at all. A good model should reflect that range of opinions, not give a single "average" answer. So we tested our method on lung CT scans and brain MRI scans, each labeled by several doctors. It worked really well: on the brain MRI data, our model's predictions varied about as much as the doctors' own labels did.

The MRI project I had picked just to save compute ended up shaping part of a new paper.

## The same thing happened with human motion

I worked on PoseShield with a friend, a project about fixing human body poses where the body collides with itself. When it was done, I thought it was my last human motion project.

Now I work on human-robot interaction with TRI, and human motion is part of my research again: we use it to generate how a person moves while working with a robot.

## What I took away

You never know which part of your background will matter later. Research is not a small circle. So when someone asks me to work on something outside my usual topics, I usually say yes. Who knows, it might come back again.
