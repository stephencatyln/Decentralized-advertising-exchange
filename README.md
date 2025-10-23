# Decentralized Advertising Exchange

A blockchain-based advertising marketplace connecting publishers directly with advertisers, eliminating intermediaries and maximizing revenue.

## Overview

This project creates a transparent, efficient advertising exchange that connects publishers (content creators, news sites, bloggers) directly with advertisers. By removing traditional ad tech intermediaries who take 30%+ cuts, publishers can increase revenue by 25% while advertisers gain more control and transparency. The digital advertising market is valued at $600 billion globally.

## Problem Statement

Traditional digital advertising faces significant challenges:
- **High Intermediary Fees**: Ad tech companies take 30-50% of advertiser spend
- **Lack of Transparency**: Publishers don't know true advertiser budgets
- **Ad Fraud**: Fake impressions and bot traffic cost $81 billion annually
- **Payment Delays**: Publishers wait 30-90 days for payments
- **Complex Attribution**: Difficult to verify actual ad impressions
- **Privacy Concerns**: Invasive tracking without user consent

## Solution

Our decentralized advertising exchange provides:
- **Direct Connections**: Publishers and advertisers transact peer-to-peer
- **Fraud Prevention**: Blockchain verification of genuine impressions
- **Instant Settlements**: Smart contract-based immediate payments
- **Transparent Pricing**: Open marketplace with visible rates
- **Fair Revenue Split**: Publishers keep 95%+ of advertiser spend
- **Verifiable Metrics**: Immutable impression and click tracking

## Real-World Application

**News Publisher Example**: A news website with 5 million monthly visitors previously earned $50,000/month through traditional ad networks (after 30% fees). Using the decentralized exchange, they negotiate directly with 50 advertisers, eliminate the middleman, and increase revenue to $65,000/month (+30%) while advertisers pay the same rates but get better placement and reporting.

## Market Opportunity

- **Market Size**: $600 billion digital advertising market
- **Intermediary Waste**: $180 billion paid to ad tech middlemen annually
- **Target Users**: 50M+ publishers, 10M+ advertisers worldwide
- **Revenue Model**: 2-5% platform fee vs 30-50% traditional fees
- **Ad Fraud Reduction**: $81B annual fraud could be eliminated

## Smart Contracts

### ad-impression-matcher

The core contract handles:
- Ad impression tracking and verification
- Matching advertiser demand with publisher supply
- Automated payment settlements based on performance
- Fraud detection and prevention mechanisms
- Campaign budget management
- Click-through rate (CTR) tracking
- Impression authenticity verification
- Revenue distribution to publishers

## Technical Architecture

### Publisher Integration
- Simple JavaScript SDK for ad placement
- Real-time impression reporting
- Ad slot management and optimization
- Performance analytics dashboard
- Multiple ad format support (display, video, native)

### Advertiser Tools
- Campaign creation and budget allocation
- Audience targeting parameters
- Real-time performance monitoring
- A/B testing capabilities
- ROI tracking and attribution

### Fraud Prevention
- Device fingerprinting to detect bots
- Behavioral analysis for genuine users
- IP reputation scoring
- Time-based pattern detection
- Cross-verification with multiple data sources

### Payment System
- Escrow-based campaign funding
- Per-impression micro-payments
- Instant settlement upon verification
- Multi-currency support
- Transparent fee structure

## Getting Started

### Prerequisites
- Clarinet CLI
- Stacks wallet
- Node.js (for integration)
- Web property or advertising budget

### Installation

```bash
# Clone the repository
git clone https://github.com/stephencatyln/Decentralized-advertising-exchange.git

# Navigate to project directory
cd Decentralized-advertising-exchange

# Install dependencies
npm install

# Run contract checks
clarinet check
```

### Testing

```bash
# Run all tests
npm test

# Run specific contract tests
clarinet test tests/ad-impression-matcher_test.ts
```

## Contract Functions

### Publisher Functions
- `register-publisher`: Enroll as ad space provider
- `create-ad-slot`: Define available ad placements
- `report-impression`: Record served ad impression
- `report-click`: Track user engagement
- `claim-earnings`: Withdraw accumulated revenue
- `update-ad-preferences`: Modify targeting and categories

### Advertiser Functions
- `register-advertiser`: Create advertiser account
- `create-campaign`: Launch ad campaign with budget
- `fund-campaign`: Deposit funds to escrow
- `pause-campaign`: Temporarily stop ad serving
- `resume-campaign`: Restart paused campaign
- `get-campaign-stats`: View performance metrics

### Marketplace Functions
- `match-ad-request`: Real-time ad serving algorithm
- `verify-impression`: Validate genuine impression
- `detect-fraud`: Flag suspicious activity
- `calculate-payout`: Compute publisher earnings
- `settle-payment`: Execute fund transfer

### Administration
- `set-platform-fee`: Configure exchange fee (owner only)
- `register-verifier`: Add fraud detection nodes
- `update-pricing-model`: Adjust CPM/CPC rates
- `ban-fraudulent-actor`: Remove bad actors

### Read-Only Functions
- `get-publisher-stats`: Revenue and impression data
- `get-advertiser-stats`: Campaign performance
- `get-ad-slot`: Retrieve slot specifications
- `get-campaign`: Access campaign details
- `check-impression-validity`: Verify impression authenticity
- `calculate-fees`: Preview platform charges

## Ad Formats Supported

### Display Ads
- Banner ads (728x90, 300x250, 160x600)
- Skyscraper ads
- Rectangle ads
- Mobile optimized sizes

### Video Ads
- Pre-roll (before content)
- Mid-roll (during content)
- Post-roll (after content)
- Outstream video

### Native Ads
- In-feed content
- Recommendation widgets
- Sponsored listings
- Contextual placements

## Pricing Models

### Cost Per Mille (CPM)
- Publishers earn per 1,000 impressions
- Typical range: $2-$15 CPM depending on niche
- Premium content: up to $50 CPM

### Cost Per Click (CPC)
- Payment triggered on user click
- Range: $0.10-$5.00 per click
- Higher engagement = higher rates

### Cost Per Action (CPA)
- Payment for completed conversions
- E-commerce: 5-15% of sale value
- Lead generation: $5-$50 per lead

## Revenue Example

### Medium Publisher (1M monthly impressions)
- **Traditional Network**: $3 CPM × 1M = $3,000 - 30% fee = **$2,100/month**
- **Decentralized Exchange**: $3 CPM × 1M = $3,000 - 5% fee = **$2,850/month**
- **Increase**: +$750/month (+35.7%)

### Large Publisher (50M monthly impressions)
- **Traditional**: $5 CPM × 50M = $250,000 - 30% = **$175,000/month**
- **Decentralized**: $5 CPM × 50M = $250,000 - 5% = **$237,500/month**
- **Increase**: +$62,500/month (+35.7%)

## Anti-Fraud Mechanisms

### Impression Verification
- Browser fingerprinting
- Device uniqueness scoring
- Geographic validation
- Time-based anomaly detection
- Mouse movement and scroll tracking

### Click Validation
- Human behavior patterns
- Time-to-click analysis
- Click coordinates verification
- Referrer validation
- Cookie consistency checks

### Publisher Verification
- Domain reputation scoring
- Traffic source analysis
- Historical performance review
- Third-party traffic audits
- Whitelist/blacklist management

## Privacy & Compliance

### GDPR Compliant
- User consent management
- Data minimization principles
- Right to deletion support
- Transparent data usage

### CCPA Compatible
- California privacy rights
- Opt-out mechanisms
- Data disclosure requirements

### No Third-Party Cookies
- First-party data only
- Contextual targeting
- Privacy-preserving attribution

## Roadmap

### Phase 1 (Current)
- Basic publisher/advertiser registration
- Impression tracking and verification
- Simple payment settlements
- CPM pricing model

### Phase 2
- Advanced fraud detection AI
- Real-time bidding (RTB) integration
- Video ad support
- Mobile app SDK

### Phase 3
- Programmatic buying
- Private marketplace deals
- Advanced audience targeting
- Cross-chain payment support

## Competitive Advantages

| Feature | Traditional Networks | Decentralized Exchange |
|---------|---------------------|------------------------|
| Revenue Share | 50-70% to publisher | 95%+ to publisher |
| Payment Speed | 30-90 days | Instant |
| Transparency | Opaque | Fully transparent |
| Fraud Protection | Limited | Blockchain-verified |
| Minimum Payout | $100-$1,000 | No minimum |
| Setup Time | 1-2 weeks | Minutes |

## Integration Examples

### Publisher Integration (JavaScript)
```javascript
// Load DecentralizedAds SDK
import { AdSlot } from 'decentralized-ads-sdk';

// Create ad slot
const adSlot = new AdSlot({
  publisherId: 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM',
  slotId: 'header-banner-728x90',
  width: 728,
  height: 90,
  categories: ['technology', 'business']
});

// Request and display ad
adSlot.load();
```

### Advertiser Campaign Creation
```javascript
import { Campaign } from 'decentralized-ads-sdk';

const campaign = new Campaign({
  advertiserId: 'ST2JHG321N4VJHA3DXEXD4BXPWXWFQBQ8WWXP4VGG',
  budget: 10000, // $10,000
  targetCPM: 5.00,
  categories: ['technology'],
  geoTargets: ['US', 'UK', 'CA']
});

await campaign.launch();
```

## Contributing

We welcome contributions from ad tech professionals, blockchain developers, and digital publishers. Please read our contributing guidelines and submit pull requests.

## License

MIT License - see LICENSE file for details

## Contact & Support

- **GitHub**: [stephencatyln/Decentralized-advertising-exchange](https://github.com/stephencatyln/Decentralized-advertising-exchange)
- **Issues**: Report bugs and request features through GitHub Issues
- **Documentation**: Full API documentation available in `/docs`
- **Publisher Support**: Integration guides and best practices
- **Advertiser Support**: Campaign optimization tips

## Acknowledgments

Built with Clarinet and the Stacks blockchain. Special thanks to the digital advertising community working toward transparency and fairness.

---

*Democratizing digital advertising through blockchain technology*
