Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457853;
	b=N5YzQvIfdKKxhC9uqx695KtYElp7G+gl3Ab6g7MRaZiRj+M5Uyb3d0KB0AnZwNhmdrqE
	 TwmYzNOMirya5F5OeEr0sfvSgwpiwoLJmAT24DjrTO2gGxYq3LFmoBdzJ6kVMbfgbi8kL
	 WOkojYyTOncz35s0GGNzl+pf6n/xzTVXJ8DAFUdhGr8xkZmcDGis7G5S9Je24Uqn2vLoq
	 mmjwkpjPnsxY8Hsh8n34spN2jzq7k1OhcnBI/J7KMlZ28c+gEiX0NS5ED4XVfLbmti/d+
	 aW3sCTBiJa1LKus7RXxhG+1538emAdUoa31k/doGY5LpRfwbm0jBxTZToJr0OzinF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xLShS4D0Rrlsu8hWJ/M34EW+1Fw7+1QinUpxlEpLg/8=;
	b=PbFTa7+VQB5hJU521vibX5yBsh9ZDZPL/no+ArH75AV0gMmkUZKpErER6axsMNChDEgR
	 M4E2MECYuUXpBKyv/JqpMWcxsvsWsE+LL2jTWrPa2wMQs3SIKRKbcDyJD4C+pc1zSwJuu
	 abz4wEdfz7QwEjMB8w34+jqxlCWaCj4v5mRklliKevlqLB9f6tv4auB80sZlJ0aKkwUDE
	 LCwmcteReYQjWuO/F0Cxm0oj9x1quwlGlqsy32wnmgr7w3JmdYRZeyiDr97nqX2cFvH9Z
	 j85wtyIZzRCpsfHwVGuiWZYdL0TTGzdIlFFfOzurpFrhDkEupwlc6xLtnQah/lGE7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ishGR9Jy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317E8606A339
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 21:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ishGR9Jy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D23C1F00936;
	Wed, 16 Dec 2026 21:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457852;
	bh=xLShS4D0Rrlsu8hWJ/M34EW+1Fw7+1QinUpxlEpLg/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ishGR9Jy6cupyWwJnRTILxcfYaZQ0yRZKO45Z0ZgfJILTd7JItnB63eueJf5G0uAC
	 +1zxdYon1PVGKOJ/7DkYWXNAjSJ8pwzvRO3Czl92rZxhHa+2mPrU46cFTO04GNsTQY
	 N/OSM7RMXvKVhSA73OB6CQKmg5Uk7iTrfMqHanzxYBp0OSyC/fMZ9I4XlBgEh0iD/x
	 t25rFh6BVjmB0Cd5kCQglPDwPaanXWiV3B+hCocpfoWzh5fWh3QqUK0oRGkkOP+eQH
	 4lVyjUuFpYJqkKBYEN4efo4g1YP6nZn6BdSnA8DI3oCr0ht3jnIyUN0twp4fsGlsC0
	 /CIn7Fw/g1zUg==
Date: Wed, 16 Dec 2026 13:50:50 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: "Andy Crichton (andcrich)" <andcrich@cisco.com>
Cc: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: Re: HSS/LMS and XMSS verification in the kernel PKCS#7 path
Message-ID: <20261216215050.GA17828@quark>
References: <PH4PPFABB70E9EBC3BFC7322DB84BF8796DD85F2@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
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
In-Reply-To: <PH4PPFABB70E9EBC3BFC7322DB84BF8796DD85F2@PH4PPFABB70E9EB.namprd11.prod.outlook.com>

Hi Andy,

On Tue, Dec 15, 2026 at 11:31:07AM +0000, Andy Crichton (andcrich) wrote:
> Hi,
> 
> I'm looking at verify-only support for HSS/LMS and XMSS in the kernel's
> PKCS#7 path, including X.509 public-key parsing and software signature
> verification. 
> 
> I saw the crypto: cmh series for hardware-backed LMS and XMSS. Is
> anyone already working on X.509 or PKCS#7 integration? 

PKCS#7 has a lot of implementation hazards and isn't very suitable for
use in security-critical applications.  PKCS#7 vulnerabilities regularly
go by on the mailing list.  So this request isn't off to a great start.

But in any case the first step would be actually implementing these
algorithms.  There is nothing to "integrate" into PKCS#7 until they are
implemented.  (And they cannot be supported in random hardware drivers
unless there is a software implementation too.)

However, just to put this in context, someone sends a request for a new
crypto algorithm to the kernel community about once a week.  Just last
week was SM2, as well as ML-KEM and several different ML-KEM hybrids;
the week before was ARIA; last month was AEGIS-128X4.

The kernel community is already drowning in technical debt from the huge
number of random crypto algorithms supported and legacy drivers.  I'm
having to spend time cleaning up obsolete code for ARC4, DES, Blowfish,
FCrypt, PCBC, etc. and broken crypto drivers from the early 2000s.

So I'm afraid the bar to add new crypto algorithms is quite high, and
most requests need to be ignored/declined/deferred.  I already added
ML-DSA support to serve the quantum-resistant signature case, so it's
not like there isn't a solution offered already.  There are other higher
priorities at the moment, like supporting ML-KEM hybrids (which multiple
users need) and fixing some of the existing implementations and APIs.

If more people would help with these things (including cleaning up what
is already there rather than piling onto it and then disappearing), then
adding new features could be more feasible.  Otherwise it makes sense to
focus our efforts on the highest priority items.

- Eric
