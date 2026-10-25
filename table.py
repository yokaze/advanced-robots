for i in range(4):
    cargo = max(1,  i)
    cargo2 = cargo + 3
    speed = 2 ** i
    energy = speed ** 0.8
    eff1 = cargo * speed / energy
    eff2 = cargo2 * speed / energy / 4
    print('| Fast  MK%d | %2d (%2d) | %2dx | %5.2fx | %5.2fx (%4.2fx) |' % (i, cargo, cargo2, speed, energy, eff1, eff2))

for i in range(4):
    cargo = 2 ** i
    cargo2 = cargo + 3
    speed = max(i, 1)
    energy = speed ** 0.8
    eff1 = cargo * speed / energy
    eff2 = cargo2 * speed / energy / 4
    print('| Heavy MK%d | %2d (%2d) | %2dx | %5.2fx | %5.2fx (%4.2fx) |' % (i, cargo, cargo2, speed, energy, eff1, eff2))
