"""Unity-feedback voltage buffer with a class-A pull-down."""
from circuit import Circuit
from regulator import mos, regulator


def design(caps=8, bias=70, sink=5, zero=11):
    c=Circuit('ics55_vref','vdd g vin en out')
    regulator(c,'out',branches=['out'],width=10,length=1,caps=caps,bias=bias,zero=zero)
    for i in range(sink):
        mos(c,f'sink{i}','out bn g g','n',4,4)
    return c


if __name__ == '__main__': design().write('views')
