Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275542;
	b=KhS+oaFTQx9PsOm8wl7VfkZh5cAStGEMhKSLXsp1Pvod3t2hmW7In+m8t+4+dn61Ge4N
	 9grj9YjaEVgdwZUqFpw1qjvREnLQTXi2dmmHm5OuFjpKV/E5BsJhi3VfjbX8D4EI/45PG
	 00UEqcH023RQliJFTobmu0dSxvX9XcVhnf5TS263ABK6/vtcsQryDYmQPoAMUN1AjyKFI
	 XAUDyC+JugUlZwQFQfvFISbcv2CbewjxcDnzdCsUVg5HJfjsIRyYIQEtyEBhnklnS0uA5
	 rniw1YJtrHMz1AqEidIyDJzuD6B+B6gm0ED89CG/auW+ZWK/rdv+ZU7h3V2VkclE+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275542;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ip/6J3PqVKDgcHqn0dxt6Vm6UlITBXNakGMlAahiJuE=;
	b=Cs1UZ8KIg4NsGUW282y/5BT+0pzE1DvDC+eKneE1wmR74ZwvcKl7VpxVqebW/HYtXB1W
	 6ZE0g6fXbiRCUNk9nRR82uMHh8yrhj/7rQKtKzHPT6lwtqNHMjGyxcV3C/Xuipp4LJxah
	 JY7sfO+5ZHoucBHGLEyFoWnb33IvNw2lH+dwXz/i0JUXlH83kP9NznleF96ZxVW5sxegC
	 WynCp+FarJgKEeQfpefRPcecJapuNY87s7xTz0+PWm93RPkkol7ad5upywjV2/JEOtgtz
	 2Bee4ZfKCHkP/9ontYTCp8NyeDTOhdE7Xx/o6VZyydXzB/+DhnW4MsU7TYP6s5gvX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EX/VWkyL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7921D606A31D;
	Mon, 14 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EX/VWkyL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16FC91F01564;
	Mon, 14 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275542;
	bh=ip/6J3PqVKDgcHqn0dxt6Vm6UlITBXNakGMlAahiJuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EX/VWkyLKMVKRwxpUbxnlxwAYEnAMWoOxAwZMXTG2PFHGflNkD42XSrTXazvC+nH/
	 fLuYuKgERlU9A60wZ0cVOdehr9811uxvNim7nz3I1JZBlKUg9jVtOzN//HayIScTl/
	 sCYj+3w9wORhN98pBhZ8nSVyQRnsZnVArHRpRoBxTkXUopHoQqVCYRs4oQjaoA/1WW
	 RgaSjWvoao7YA7FnypsTEeV/DvnfF92FP5KMeiptbksG+eahWGcwa7/4E25TBbsKnP
	 gF/KxfUJgKwQ5PZCSLiKL4pL0CCtAWX3LuUWdz0zR6kr38gJFq4rFgRTEU6AOM2Zon
	 4PWXZt0FltPrA==
Date: Mon, 14 Dec 2026 19:12:20 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org, linux-mips@vger.kernel.org
Subject: Re: [PATCH 0/4] lib/crypto: mips: Fix Octeon SHA on little-endian
 kernels
Message-ID: <20261214191220.GA39885@google.com>
References: <20261214132952.11288-1-kaloz@kernel.org>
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
In-Reply-To: <20261214132952.11288-1-kaloz@kernel.org>

On Mon, Dec 14, 2026 at 02:29:48PM +0100, Imre Kaloz wrote:
> Commit dd2a4edb26e1 ("lib/crypto: mips: Disable Octeon SHA code on
> little-endian kernels") disabled the Octeon SHA-1, SHA-256 and SHA-512
> code on little-endian kernels, as it could not be tested there. This
> series fixes the three byte-order bugs that commit describes and
> enables the code again.

This still isn't testable in QEMU, though.  And since the little-endian
support never worked before, it's a new feature and the following from
Documentation/crypto/libcrypto.rst applies:

    Since correctness is essential in cryptographic code, new
    architecture-optimized code is accepted only if it can be tested in
    QEMU.

The only reason the code with big-endian support is still there is that
it was a pre-existing feature and it was plausible that it worked.
Anything new requires QEMU support to make it easy to test.

(And this is one of the few stragglers left; even the sparc and s390
optimized code is now testable in QEMU.)

I can apply patch 1 since it's an obvious cleanup.

- Eric
