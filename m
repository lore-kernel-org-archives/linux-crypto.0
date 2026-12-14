Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281365;
	b=hKPjggMeGm+ukY/4McpV7d5/C5HLRAWhc5Tcs1ekemcZJzGojc4ZZ3qFcrFq4BGUpQbH
	 9hfj5tMNm3HXN0qJpFk2v3LHFuaNaV8kbR0zsEhtgEu4idkgcfLAFRHo3HQQxyqnYKv5J
	 zhf/KLxUsvS6YQLUCdlpQGJ7yP3PFO+lr95+Ga1ID9NVQlk/pu6SrfJXtj3Sex91qcm/v
	 rOJ3TPRlrIy1FGOY5n5u7+No/vVUz70FLbH5EOY8MPq9pDk6aQxVkyyIlgzpuwwfkPJjt
	 e7ilz/51HVWbKBx/6VC6CBHrMzg1N1qOp/51kBNCGwwe8tVwWpyYDEjz/dliRAisulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281365;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=pcnwu1w4didiD1HSRDelILx/bCKMylMJk27k4zpzmJk=;
	b=SwDjbP9ZFq34CURZ6p88nTKiG8SAgCvk+YsDpBf1V30I58mBxSfGvjtriWWu16c1WkqJ
	 57vkMYCqvkpe5at4ae7Xl2DidjwGIzC1d7NgH9KwwsN9z8GzjxeUOoKcdk874Thsh12VO
	 FtTS+1rIDEx6zc/dzPfC6G+0OBzStnyt0sBClOCdlvWW6FTRQQmS9Jy6shne9d+LmUR4P
	 buS8l7xIYhXex3fdiiOfh75iAMHosJGF1aVDqzg7T90TkC8luMWkQPSxWr9FhOFZ8dmKf
	 CPmxBGGVtZZxP9H3IFM/L5zLRwmuLA4KvdYSBVugz9amQ3PNOJuNJs4EqrtFheOfvBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jV4Auh9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2798606A33C
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 20:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jV4Auh9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3692A1F01564
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 20:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281365;
	bh=pcnwu1w4didiD1HSRDelILx/bCKMylMJk27k4zpzmJk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jV4Auh9Fr4aUULEuYuCFvXI6n5FGAtNQhHuxqMiuhG7abb23QETcm4U6Y47JG4p9N
	 TDx7DQQ1td69fMUJscT3625F3OFooAx8aC7oy0BeFyDiAHrAOizdrT1Nb318a8Oded
	 Ni4DWUjUbS1C5J3Z4uFDLj6d2VAgBuSqKR3GAHOmJtqZc8Sw2f3/wV4ruv57Apw5ZB
	 z99UK5QziE+S3KFhBdDGUh7tKpNs0XtqNssjyhasEq4B0JTklrDxjJ8yLkZGMtIOqR
	 CiUnCyZ2l+L7JwfdlAhW3LZwHgRwZlnqKp3moymi5PxZeuyp5ulJXGg8lm0YzMgU1F
	 lvPgdoVotH6Pw==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8D5AB198003A;
	Mon, 14 Dec 2026 15:49:23 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 14 Dec 2026 15:49:23 -0500
X-ME-Sender: <xms:UVYga__g4ysIZ9pnZCskATZl16dwD2gTTAPV3YKKqcls628k6foUTQ>
    <xme:UVYga2i6ztRLI4ydJ8qRQOcIijMZ7yj121yFZE_wRP-qs_YrxGCkcGigPeWVnEwDC
    QFSxkbJrfOSP57Fs3LcGwsKwUZfL8LUP41dtwuauZEah7SJSEfwhGA>
X-ME-Proxy-Cause: dmFkZTGQuzRVqY7FNy4CDv6P8NGAbocyK88YAHwuC5wmhaDtwrtAMkBpe5XMws9Z3vZc2L
    eOYligasH7oeFhMAbUakHyoEXcEIezbx5bxNtd0VpZ6UKbb910Gyeiik8aPFqwI8h5SdZ4
    1dVi/ZdRuJU8Lzv8bfTCXNfZLw1vYZ78qQu0jhzkHeRM3kfOKF69JFU6jkO6GZQYRhVdiD
    Ic5Bg0pFXs4ScyDYIMYZbI/t0a5udyC+tyeYHLIepCTQH3ENWP9WSAVBYowZTx37xZCD0i
    Vvsnwgtd3aR6cUqPHz/+VA3Uyi34vIRwuAqolb8TVKnJYa0INxRDzuLu1lh5fkfenBz9k8
    cLIJMnVEUbRO/IXRZhnP619QMvrfaspJf+fVPwITcFgWDdp7vGipuP3mFocSoKf36ILMMi
    RUlYQzjnnpve0CNUVACylHioI22eSpaBGBuvP53UD8jNbROz0kgfTNwofRyRDK5EfP++mz
    fjEXTLInRty/Ttenfl8k787P+luMKjAbpIuktibMkn6uP2HQ5cgj2VJ8coqim/x2nMBwdV
    PTOXjlv3f7zqp4Pxsgbmy0ARMIZLSb6C6l9N54arKHE/9gSga6s/liQmMDYNNT1nJStW3U
    Zmy0TQQJHL0nTWtWjI9t4sg+IBFmAsF8OqRZ7gtPTn2xZqi/d/8PaxJG2u1w
X-ME-Proxy: <xmx:U1Yga9ikyzOAqY_q0rr7ONNlyjOBgd_R8jZf38RykFXA22YXH9yewQ>
    <xmx:U1Yga0REvUmnugxFkjzzvzpnm_t2tcxendb5ij78hYtjJ0n82I320g>
    <xmx:U1Yga_UE30Kx3JGHwfGRBdCr0spoaRhmK4Vyr4Y6nnW4bmST41EY1w>
    <xmx:U1Yga4So9G2fQRH9eaRna6oLPQSHnnWVheZAgWopQ1EUMIlg0DuM0g>
    <xmx:U1Yga5ks97mHF9UyKQLDEDnSDbFaNXa8MbZtK1X3JurM8ccQkTdcIKRJ>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DB61C2F8005A; Mon, 14 Dec 2026 15:49:21 -0500 (EST)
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
Date: Mon, 14 Dec 2026 21:49:01 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
 "Ard Biesheuvel" <ardb@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-crypto@vger.kernel.org, linux-mips@vger.kernel.org
Message-Id: <2f5ad45d-16eb-4b9a-aa13-7e8acfe7a2df@app.fastmail.com>
In-Reply-To: <20261214191220.GA39885@google.com>
References: <20261214132952.11288-1-kaloz@kernel.org>
 <20261214191220.GA39885@google.com>
Subject: Re: [PATCH 0/4] lib/crypto: mips: Fix Octeon SHA on little-endian kernels
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Eric,

On Mon, Dec 14, 2026, at 20:12, Eric Biggers wrote:
> On Mon, Dec 14, 2026 at 02:29:48PM +0100, Imre Kaloz wrote:
>> Commit dd2a4edb26e1 ("lib/crypto: mips: Disable Octeon SHA code on
>> little-endian kernels") disabled the Octeon SHA-1, SHA-256 and SHA-512
>> code on little-endian kernels, as it could not be tested there. This
>> series fixes the three byte-order bugs that commit describes and
>> enables the code again.
>
> This still isn't testable in QEMU, though.  And since the little-endian
> support never worked before, it's a new feature and the following from
> Documentation/crypto/libcrypto.rst applies:
>
>     Since correctness is essential in cryptographic code, new
>     architecture-optimized code is accepted only if it can be tested in
>     QEMU.
>
> The only reason the code with big-endian support is still there is that
> it was a pre-existing feature and it was plausible that it worked.
> Anything new requires QEMU support to make it easy to test.
>
> (And this is one of the few stragglers left; even the sparc and s390
> optimized code is now testable in QEMU.)
>
> I can apply patch 1 since it's an obvious cleanup.

Thanks for the quick look, and yes, please take patch 1.

On QEMU: Kirill Korinsky has a series on qemu-devel that adds an
Octeon III machine (EBB7304, CN73xx) with a model of the crypto
coprocessor:

https://lore.kernel.org/r/20261113214926.98536-1-kirill@korins.ky

With it and the U-Boot binary from his tests, a cavium_octeon_defconfig
kernel boots and runs the lib/crypto KUnit suites. The only kernel
change needed is a small MIPS fix for the legacy PCI MSI setup on CIU3
parts, which I'm sending to linux-mips. The Octeon SHA-1, SHA-256 and
SHA-512 code passes there, as does the AES and GHASH code I'm about to
post.

The catch for this series is that the machine is big-endian only for
now, so the little-endian side still can't be tested in QEMU. I'll talk
to Kirill about adding it. Until then I'm fine with leaving 2-4 out.
Patches 2 and 3 don't change the big-endian object code, so I can
resend them together with 4 once a little-endian Octeon kernel boots
in QEMU.


Thanks,
Imre
