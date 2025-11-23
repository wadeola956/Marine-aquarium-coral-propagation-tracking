# Marine Aquarium Coral Propagation Tracking

A comprehensive blockchain-based platform for documenting coral fragments, tracking growth rates, and managing aquaculture inventory in conservation breeding programs.

## Overview

This smart contract system provides a transparent, immutable ledger for marine aquarium coral propagation operations. It enables conservation breeders to document coral fragments, monitor growth progress, manage critical water parameters, coordinate sales, and support reef conservation efforts through verifiable data management.

## Features

### Coral Fragment Management
- Register new coral fragments with unique identifiers
- Document source colony information and genetic lineage
- Track fragment location within facility
- Record initial size and health metrics

### Growth Tracking
- Monitor fragment growth rates over time
- Document size measurements at regular intervals
- Track color development and polyp extension
- Record health status changes

### Water Parameter Management
- Log temperature, salinity, pH, and alkalinity readings
- Track calcium, magnesium, and phosphate levels
- Document lighting intensity and spectrum
- Monitor flow rates and patterns

### Sales Coordination
- List available fragments for sale
- Track pricing based on size, color, and rarity
- Record sales transactions and buyer information
- Maintain inventory availability status

### Conservation Support
- Document contribution to reef conservation
- Track fragment survival rates
- Generate reports for conservation organizations
- Support sustainable aquaculture practices

## Smart Contract Architecture

The system implements a single comprehensive contract:

- **coral-propagation-manager**: Core contract managing all coral propagation operations including fragment registration, growth tracking, water parameter monitoring, sales coordination, and conservation data management.

## Data Structures

### Coral Fragment Record
- Fragment ID
- Source colony information
- Species identification
- Initial size and condition
- Location within facility
- Registration timestamp

### Growth Record
- Fragment ID
- Measurement date
- Size metrics (length, width, height)
- Polyp count
- Color assessment
- Health status

### Water Parameter Log
- Timestamp
- Temperature
- Salinity
- pH level
- Alkalinity
- Calcium concentration
- Other trace elements

### Sales Record
- Fragment ID
- Sale price
- Buyer information
- Transaction date
- Fragment condition at sale

## Benefits

- **Transparency**: Immutable record of coral propagation activities
- **Traceability**: Complete history from source colony to sale
- **Quality Assurance**: Documented growth conditions and health metrics
- **Conservation Impact**: Verifiable contribution to reef preservation
- **Market Trust**: Authenticated fragment provenance and care history
- **Research Value**: Data collection for propagation techniques improvement

## Technology Stack

- **Blockchain**: Stacks blockchain
- **Smart Contract Language**: Clarity
- **Development Framework**: Clarinet

## Getting Started

### Prerequisites
- Clarinet installed
- Stacks wallet for contract deployment
- Node.js for testing environment

### Installation
```bash
# Clone the repository
git clone https://github.com/wadeola956/Marine-aquarium-coral-propagation-tracking.git

# Navigate to project directory
cd Marine-aquarium-coral-propagation-tracking

# Install dependencies
npm install

# Run contract checks
clarinet check
```

### Testing
```bash
# Run all tests
clarinet test

# Check contract syntax
clarinet check
```

## Usage Examples

### Register New Fragment
Register a newly cut coral fragment with source information and initial metrics.

### Record Growth Measurement
Document fragment growth at regular intervals with size and health data.

### Log Water Parameters
Record critical water quality parameters affecting coral health.

### Process Sale
Complete fragment sale transaction with buyer details and pricing.

## Conservation Impact

This platform supports marine conservation by:
- Reducing wild coral collection pressure
- Promoting sustainable aquaculture practices
- Providing data for research and conservation programs
- Enabling traceability for legally propagated corals
- Supporting reef restoration initiatives

## Security Considerations

- Access control for fragment registration
- Data validation for measurements
- Immutable historical records
- Protected sales transaction data

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

## License

MIT License

## Contact

For questions or support, please open an issue in the GitHub repository.

## Acknowledgments

Built to support marine conservation efforts and sustainable coral aquaculture practices worldwide.
