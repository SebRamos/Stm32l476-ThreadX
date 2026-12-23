class Driver
{
    public:
    Driver(unsigned int value) :
        value_ { value }
    { 
    }

    unsigned int getValue() const
    {
        return value_;
    }

    private:
    unsigned int value_;
};

Driver imu(42);
int speed = 31;

extern "C" int main()
{
    volatile unsigned int result = imu.getValue();

    while (true)
    { }
    
    return 0;
}