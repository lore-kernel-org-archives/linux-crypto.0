Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709816;
	b=1YRcIwPFJexS1bcYYStnIDk7DfxHfBltn5NWXk2kA3ek0/6ZLmCg8GqYmyco3ZwEMXda
	 r+SwepQD3f4TWINSpM5Vqz2U25g0ltgf2m2BzEz4gCtpWfPGLxZPY7vaAc3eFVermbgrf
	 fYvNJrbNwi2/LW/P8+/8LMdWRnM9V/MzFsjnNxgOAB5S+Y18IAsUgqSw3yqYmy5pgE2jw
	 hqnMmZcjDQvuEzhiND0ktkBelKQlk4xx+OX2pY5wSrkZRdtIXCgRCXe+4Sq4nEwzvqN/2
	 c3qOP1BBphf2ogKW8wRM4usbZLlwYpvif7exzzANDN++YnBkQeA1XpWjEgkWBMqWmGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709816;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=okN0HvOAdQT3Jc1illG1j4vWW93Kv5k1sqXf5dwhmMc=;
	b=P1IwfoYdEMDV7y+yaW0BbS/o7aZMkrO2QibrvU75HHFHwjnEYo1gUIbs9xVNotKE7P4s
	 /MzEfVTjaZmSySyfLnT5I7e/Pf3TOC2euBeVZUiddlChEgEoRNuPR82738rr0SOdT8v22
	 QWwzB2Wi9eZgEkjcVS1t2ieyy5+Xd/euVDk44FM3chSCH/PYYDMWT1ZUj7b1OW9kseyQv
	 6PshwQ1o508Z50sjxRhKp5SSKdVmgeyrm7xIXCc8GP2uRvclLdLMFBzFvivg2v5vxGAOZ
	 rtbYR614Mx7yCiUEtSKrCdnmHVMwwAXg2oac9KpF0xp3PCePl8kySn3qxwbPSmmVaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TcZ/Wv2o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8762F606A33E
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcZ/Wv2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36C71F00A15;
	Tue,  8 Dec 2026 06:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709816;
	bh=okN0HvOAdQT3Jc1illG1j4vWW93Kv5k1sqXf5dwhmMc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TcZ/Wv2orecefTyN1/Wp49a9GaYb+Oaq/z5/72IoAm2DrzyLVwCirKcNobBfHj3KQ
	 JUPFaPy3b34TOKQoDmpGxIbIw+SlM9ylkhTrtFWteWx1IacX//4fNSaPXlMipzTL19
	 Vk4mBdW4V1S/iw1mYHuG1Zv2mSjpRqRqM+GFHsMGtiR/tCVT+SnsrDU9XLnLqs+hj/
	 POWq7dkJjwHUTSQRJe7WB8zCeJBWerO8yYccHSJQilyzV/tGynMASPu0/ASmjXI0mn
	 TA66wx9qHjxqsqkgcGFuN4yEKhzn3n8efYgz6Aj5Y/p4rY3rPZ75hRixW0DyovC8Kr
	 Bl0eJDwkCQQKw==
Date: Mon, 7 Dec 2026 22:03:34 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Demian Shulhan <demyansh@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme
 implementation
Message-ID: <20261208060334.GI33613@sol>
References: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201130244.1490096-1-16567adigashreesh@gmail.com>

On Tue, Dec 01, 2026 at 06:32:36PM +0530, Shreesh Adiga wrote:
> Add a crc64_nvme implementation which benefits ARMv8.2 and
> later processors with the SHA3 extension.
> 
> Usage of EOR3 from SHA3 extension improves performance by 20% compared
> to the regular PMULL without EOR3 on Cortex-X925 measured in userspace
> benchmark for 512 byte input size.
> 
> Move the existing PMULL implementation into a __always_inline function
> and instantiate it twice with a boolean parameter which controls when
> EOR3 is used. This is only enabled for AArch64 since the SHA3 extension
> is not available in AArch32.
> 
> Use static_branch mechanism for dispatch in arm64 and enable the EOR3
> variant when the CPU is determined to be not slower due to EOR3 and
> PMULL sharing pipeline stage. Currently Neoverse N2 is placed on the
> list to disable EOR3 based on Software Optimization Guide mentioning the
> pipeline V0 being used by both PMULL and EOR3 and V used by EOR.
> 
> Tested on KUnit for correctness on both AArch32 and AArch64.
> 
> Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
> ---
> Changes in v4:
>  Fixed build failure with 2.40 and earlier binutils by specifying the
>  ARM64_ASM_PREAMBLE and .arch_extension crypto for the EOR3 asm block.
> 
> Changes in v3:
>  Avoid running EOR3 routine on Neoverse N2.
>  Reuses code from PMULL implementation which was extended to support
>  various optimizations like 4x unrolling and partial_block handling.
>  Use inline assembly for EOR3 rather than veor3q_u64() intrinsic for GCC
>  8.1 support.
> 
> Changes in v2:
>  Added 2x reduction based on fold_consts_v2, use static key for PMULL
>  and EOR3 instead of regular branch. 
> 
> Link to v1: https://lore.kernel.org/linux-crypto/20261114115749.1061233-1-16567adigashreesh@gmail.com/
> 
> Note:
>  This patch depends on mainline 
>  ff049836f05f5e46f702858a7cb949998e85a310 
>  lib/crc: Don't include <linux/types.h> in NEON intrinsics code
>  It also builds on top of crc-next submitted patch
>  lib/crc: Add 4-way folding in NEON crc64_nvme implementation
>  lib/crc/arm64/crc64-neon.h | 22 +++++++++++++
>  lib/crc/arm64/crc64.h      | 28 ++++++++++++++--
>  lib/crc/crc64-neon.c       | 66 ++++++++++++++++++++++++++++----------
>  3 files changed, 96 insertions(+), 20 deletions(-)

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git/log/?h=crc-next

- Eric
