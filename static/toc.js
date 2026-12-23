const links = document.querySelectorAll(".toc a");
const observer = new IntersectionObserver(entries => {
  const heading = entries.find(entry => entry.intersectionRatio > 0.9)?.target;
  if (!heading) return;
  for (const link of links) {
    link.classList.toggle("active", link.hash === "#" + heading.id);
  }
}, { threshold: 1 });

document.querySelectorAll(".content h2[id]").forEach(heading => observer.observe(heading));
