Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254997;
	b=aQ8bmpOTLBMfKJ6NMBolbC3dkzjEhXs3NxJ2PMqsxQSi2Y6uOFsRhnWwS/SUAVT6xY/j
	 RZ/96ItpvI3ZjvIiY1VblPAdlJcLHDnZesl4+z5YCpHpb440S9jVTpymT3U8DyA8YXzQc
	 9BTKD39T/mmJAi6xlpR1WlZ/E3m+o9MQjH8bBJpFht1yfQQnP+X7EHNqKdY1ipYHpo/86
	 HYUGcQR0xY3B7mKfj7T6T0O8OV8CpM4WlmjxiIdvFyX3Qm64M8qvR2goMRaDyI/BE/ymJ
	 pqWvPcupgvNP3s4XYUt4DDAGS+yZIxXmlieLZ8AfBFn/EcBnYoVQc5LOcigFkmukN2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xwy9wCCLl9osSP0Tdh9c6jItwA0v6TleNFda+BmEFjw=;
	b=bRPA4518p//uxo0CBBlx6X+I0J0GOP7BkjvJilTIHj7hFcRNlKmmy/ch2tqQ9mJbse5i
	 EV43q8pfx1/gWFztscQEUzQEjbi0goo3CAPVy9fV7qHxSj7EhjUZjaaz3Fa0eDr25Gfxe
	 7j4uRbZhc+wodnlVG9rf28kzdTaXHek3TUQWwZ5DNf1Gk8Te7v4McL0Up2VcNLhd3aeFX
	 q0wZ/Haw45zM0ZWYjvc+wADBJwhhnfrWHD+VqLLFmwC5g32CREDViM2kKBVMX83I0JpMb
	 CK9VdOfUWexNhzzv8D0qCgtz+kZHRaM921reOKlWd4a8XgMcWuzedCYtoBxM4f5n6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V324yd0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51890606A327;
	Mon, 14 Dec 2026 13:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V324yd0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A334F1F01567;
	Mon, 14 Dec 2026 13:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254997;
	bh=xwy9wCCLl9osSP0Tdh9c6jItwA0v6TleNFda+BmEFjw=;
	h=From:To:Cc:Subject:Date;
	b=V324yd0GNQjZdh3fkISqV2l4kfolrQlM17E8dUt8ibeaYGaluvno4q4F50wXoM4bD
	 vu0LBlic1u1GWUvq4KQ8uwIuv2ao3PyxZn9uYvrvJWYo5Lcd22ZBtLZmTzKG6btDQY
	 OI9bchJHLwbfF3aAB3kHjg2huTaJ4xjVM6DcdyXrZ3757Pj/MvTOJA7GGK6jhmvd5v
	 sDpzI1cEWd4f5Oy3RWyWCq8lv3hIGeJHuxeoboraXFIriFpBj6EvCnrRRaYaY0a766
	 yEGhh1pJKBokjoeAABq+ke7tRZzo0l5b1vd1OdnGUV950t2dRMYogRx+2dcke4+PBl
	 0DLys9enhMGJw==
From: Imre Kaloz <kaloz@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH 0/4] lib/crypto: mips: Fix Octeon SHA on little-endian kernels
Date: Mon, 14 Dec 2026 14:29:48 +0100
Message-ID: <20261214132952.11288-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit dd2a4edb26e1 ("lib/crypto: mips: Disable Octeon SHA code on
little-endian kernels") disabled the Octeon SHA-1, SHA-256 and SHA-512
code on little-endian kernels, as it could not be tested there. This
series fixes the three byte-order bugs that commit describes and
enables the code again.

Patch 1 removes a duplicate copy of the SHA macros in
<asm/octeon/crypto.h>. Patches 2 and 3 fix the SHA-1/SHA-256 and the
SHA-512 conversions, and patch 4 reverts dd2a4edb26e1.

Tested on a CN7020 (Cisco vEdge 100): the lib/crypto SHA KUnit suites
pass with the Octeon code on both big-endian and little-endian kernels,
and fail on little-endian without the fixes.

Imre Kaloz (4):
  lib/crypto: mips: Remove duplicate Octeon SHA macro definitions
  lib/crypto: mips: Fix Octeon SHA-1 and SHA-256 on little-endian
    kernels
  lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
  lib/crypto: mips: Re-enable Octeon SHA code on little-endian kernels

 arch/mips/include/asm/octeon/crypto.h | 103 +++++---------------------
 lib/crypto/Kconfig                    |   6 +-
 2 files changed, 23 insertions(+), 86 deletions(-)


base-commit: 048d80634195597b6cb42f79a20bfe2c02853252
-- 
2.47.3

