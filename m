Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020572;
	b=axVYpahRW9FMuWkxBNaHxqepwkdj2avFqu8JWO0m7GTH1XVsIRjYy0tqw4S5PUFUBUOW
	 /xczmdbTIm0Ca0IvS8lsSPbmo91QVVqJQ+h7BBBbVPP2XyXbRWsUfxknRUQ+wykayn4wI
	 vowdZunUtoXrs2zuA8C0aNVjQSeYMjTlbrZLXvrbWRmwKVCAf6/21c6v58yQ3LJMwrDWn
	 ILXn20gchByEidbDwgkmKCRRzbAlI6hAq/5rz/VaStrPjTBGUDlotu3FcfWE+SFsLFQzq
	 jqcyc3pjFTB/10nbE0nrAvy/AqKAPR7fc3toq7ynq2diYyFTqrj0HXZOo1/fUkMf7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020572;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=V0GJ9Ecv1LU/RU+zh5AsA7CTVyTqnfep4kL5O5i6Fnw=;
	b=NeQ5Zgfa4GnC6SAtq5PureKl+1GIODaWVhmqCxcv9gDwXQ9abg/2GwRBsQhdUwXysiCi
	 YjKtZC6zcL7MBsCDiIhodZk2uccYOxKWUhMaTpthfCehXvavXj2005Vm2Ivi5ya7L003x
	 kbNlC1jS1ZtAQIBuZvE6WrJRgxo6wWh2leR1/NpIXXYHGDFstjDXJQoWhl1mNBNFy5ZDa
	 rIjGLu2WfVVqqGGCLhCTeJTOJWvVVl0bo5nk8BEGycvdtWo9qS1//3zuMXcwReQ6Ipmto
	 b0ZkjJWVKjXKANfWBCEeVdzk9sGb/jRtxUanW95X5BfN62LyPdAukVaNDo5lHDQEREA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmmVkvdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605E2606A338
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 10:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmmVkvdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944821F000D9;
	Wed, 23 Dec 2026 10:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020572;
	bh=V0GJ9Ecv1LU/RU+zh5AsA7CTVyTqnfep4kL5O5i6Fnw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=PmmVkvdQnci/mh1kvmY+O7hjeos7Qlt2ViKSF5DKifFfCP98UyzhmhHprvoz9wS7G
	 IM0B2rM3DbNMnwAzqQjhav5BSwCbs+nffqb3Nw6pkgswKQY0lqxSV/Ir7swtl4J2Uo
	 QZMBkHKpJU1iUQF4K0g82BODV5Ovl9uycElTUr+SHFjVNtZHr15dqKQlTxeUzZDUy3
	 FFcfMKrH/3wveOlyHonXNWqmGz3SqwtyY3Zq4uifKKpCJmtSF4LuERkvujPNJJSQIe
	 smCd21Q41bZ0uNR1eKQHpvPlCJhO4zzx9FBn/suh/B1sL2dZpD4xKRLHzxmVo1jHEU
	 M29avpGsux+aQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id D95F0198003A;
	Wed, 23 Dec 2026 05:09:29 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Wed, 23 Dec 2026 05:09:29 -0500
X-ME-Sender: <xms:2J0ra9h2EfBktpLSIopBsFY8AcOiMifBtAxBI_ZH6mDZmUNwSnDGcQ>
    <xme:2J0ra8195KLuVVcCTKZjM78l-hMHtXO5U9Q6TtlksLGHI65-gEagU26vmh-bNmjSR
    5gkHjnuMGjdzDB6ErZ1LAxodv3GgO6niOO7ArgW2ceOPOClnrywNe6B>
X-ME-Proxy-Cause: dmFkZTEln7o186n7//bHS8455VAmIObWPnS10BDHMROgwkQD/c62LPQiwAANTdKfDBoOUq
    d12GZMacc69JdnMOVpRAunGDx7crTiOrycnwhUQO1TkuxNFH9rj5tUr84BQuP3iMMlMer2
    Bd3P1Qv2s/OVFoYixdDrxF1jQcrKPgw9A6PZ3A8MkXc9DYqSFiUxHcA7dBIALECOPvkfsB
    7Tj/0sJlwLhEP49OR4leMm4uG9zm1FoEE710g893OXES/tIDDb6CePwkCXqh1rpYbI/OqF
    f6eWW/2BoxhLxOPhyHMaNGkZFGYzrsbUkkS4Zd/9FlRolXknfCSIukAxt1OH7p/2iysrFM
    Z9SRi0PTF+2n/qREd5v0d8NT/qERkEPFHCJRZT/nKTAOOWcFrJAKLBWjqMb+DloRUfJoTl
    spzvkVafABM5aG/mwJURKOZGK5XmjfCqGV6Spz/5vlBDNsPABxQYxYa8LSKfzO6Q5SSz12
    tN9y19/5C4GWST1ZcKH4nvBSQYYYjGp1pvUw4o5XFrvPV2VSFkW4EYeHisoLl2f2DH9wAb
    xsxudMBueNG2DzOpWQ2u5jh5tsKOBF5uQumI4RYLJskRWg7w4CGXpVQCRtK554Bsj/xmxv
    2SOBYnuB/hJJ2cSFI+yR/6J7nel0cn3LucRKEPyC9brplBVGtZxEc3phWVVQ
X-ME-Proxy: <xmx:2Z0ra3PdVcuNgCT6pm7P9j5Lqz397wKp9kTBzQ6EHugOU56-qNZlXg>
    <xmx:2Z0ra42CtbMpfsRZ1dAMdhZEFC2P-3DaeYpPcKDcdpha5SGB0xytGA>
    <xmx:2Z0ra-nWodq3aaw8nyANOSE4aEo-SIYVmmt7BGMDLAqAR9k8JGi7XQ>
    <xmx:2Z0ra3UBazCNnRmBgdCDxniZtXaMpSMc0p3PNbwVCs4RPYAGU31DBQ>
    <xmx:2Z0ra8t50MNcxINazmCE9avM0UvkhDcitsWZhmbEFfUVHWv-tt1j3IkS>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 41EA3F80093; Wed, 23 Dec 2026 05:09:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:09:07 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>
Message-Id: <bbc72806-9507-4e09-ac76-e9be7dfe4e3a@app.fastmail.com>
In-Reply-To: <20261223054711.170101-1-ebiggers@kernel.org>
References: <20261223054711.170101-1-ebiggers@kernel.org>
Subject: Re: [PATCH 0/3] crypto: Prioritize library modes over template instances
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, 23 Dec 2026, at 06:47, Eric Biggers wrote:
> This series is targeting libcrypto-fixes.
>
> It fixes the cra_priority values of the library-based mode
> implementations (e.g. "hmac-sha256-lib", "xts-aes-lib") to be higher
> than template instances that use the underlying library-based algorithms
> (e.g. "hmac(sha256-lib)", "xts(ecb-aes-lib)").
>
> This ensures that if the templates get instantiated (which generally
> won't happen since the direct modes mask them, but it's still possible),
> the instances don't wrongly override the direct modes.
>
> To allow fixing this more easily, patch 1 removes the unnecessary
> priority boost from asynchronous hmac instances.
>
> Eric Biggers (3):
>   crypto: hmac - Stop boosting priority of ahash instances
>   crypto: hmac - Prioritize HMAC library over template instances
>   crypto: aes - Prioritize library modes over template instances
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>
