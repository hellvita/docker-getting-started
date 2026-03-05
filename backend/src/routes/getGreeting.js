const GREETING = 'Hello, helvita!~♥♥♥';

module.exports = async (req, res) => {
    res.send({
        greeting: GREETING,
    });
};
