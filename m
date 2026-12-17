Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550017;
	b=fdKaNBH+NBRzY617Jy73yd77p/vapn1XhyHtpg6MJUTW9MYgeO7EI8GN1Of+03eRWhTU
	 6VNqINTSKqHR0ozeFMsQZ+qbaGjHa9WeSyX/eOjREWlg6MsdlzC7HV0T/uB9GEk5ZkWlG
	 ARoOStztZvm1pyiSBF6IzwzVf1V7DVbQoWEgYtQdBnK75t7fxXK45rg0zLBLYtPeEPaAl
	 g9Cao7/Gavlxm9xJ7o3li+e26XlzL/sayS95RZLGV/i7SufQ7Vu6mdY1xHMOFamryLhWm
	 fkhr4M31RMG3ereHcGn591j80owDfPA0Oq9mEq6rgLflU8bx1mJNwkICiRXa97PT+NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kjiZgkCUZHMCksUd1PUbfp9dGDcLVlAO5Od6FsIXDpg=;
	b=DtVtO76pitvmwkZXTR55A4+WQBsplBXJpY36ZclroptAKwCD7qQpJUjeVeRZyUgA1Dl1
	 Wk/tQqlmazMAn2oEy39pPN3S7YPEjxvC6Vmebu3b7hZgudgFJmUp9gLW9YVje011ZZOb8
	 KIBaAoRp3ULbcTPkp0XVRcwhQolVgi5ZZnrF4OQyPjtfR1Adsz5BsJeoRA6vyGG9XWAQ9
	 AA8zstM/I1sAIivV/wF4vTJEIFcX+BjB9I3VpVU1Sv8xy+/hfu/8BCdecVYtZ/3hKeNqv
	 JYq3s+SWSHK0xPdu6FodeDA5xQdcg7o8a5YOXTfdYeiN2CDGrLbpr8zbE2qxT1XjytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJeLEvFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E21606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 23:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJeLEvFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3620C1F000D9;
	Thu, 17 Dec 2026 23:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550017;
	bh=kjiZgkCUZHMCksUd1PUbfp9dGDcLVlAO5Od6FsIXDpg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QJeLEvFwelyXYbJCxJ6+jYJ6iq3qeYqpL8ppoN/2pDWESRs+wnEUlrYheKvReyLYZ
	 2hFZ+qjovIJ9q0dTYhYtZVPzdhL8fomWLgJavQrK2TS8MYixQX0mT75N6Hme2+4b6d
	 YRljlIfqETwf2Th11RXZ5DX1LnrHUvfuqkPsUihUl9p2wGHJL9o8Rjy+8BFcJIPwRT
	 tEGnJGUfTrtSLM2oqxHrAJgWwcad9iyd8BnSraeqqbLqzNqgZc4fWuC4Pl9wgNTiIB
	 oGerbPZrvOJ42odDzkhMF82T88s6HJBvH0FGWBifZYmQsRDhfngZfIf915GJ+07sRA
	 x6gUdtVqdT1SA==
Date: Thu, 17 Dec 2026 23:26:55 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>
Cc: linux-crypto@vger.kernel.org,
	Horia =?utf-8?Q?Geant=C4=83?= <horia.geanta@nxp.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Purism Kernel Team <kernel@puri.sm>,
	Jarrah Gosbell <kernel@undef.tools>
Subject: Re: [BUG] caam: "sign test failed: invalid output" on loading X.509
 certificates
Message-ID: <20261217232655.GB1493153@google.com>
References: <fnKOCC34RxiZFHyXplzCKg@puri.sm>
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
In-Reply-To: <fnKOCC34RxiZFHyXplzCKg@puri.sm>

On Thu, Dec 17, 2026 at 05:39:04PM +0100, Sebastian Krzyszkowiak wrote:
> Hello,
> 
> As of Linux 7.3.9, it seems like caam on imx8mq is fairly broken. Enabling 
> CONFIG_CRYPTO_SELFTESTS makes dmesg scream about several failures, and various 
> features like module signature verification can end up not working properly 
> afterwards.
> 
> Fortunately, most of the issues are already fixed in cryptodev-2.6's master 
> branch. For anyone interested, these three commits in particular make the 
> actual difference:
> 
> 277d9ab1a457 ("crypto: caam - Fix wrong unmap operations")
> 69d1a4c1ff1d ("crypto: caam - Use bounce buffer for unaligned RSA destination 
> buffers")
> fca4d41f5686 ("crypto: algapi - add REQ_VIRT to shash/scomp type check")
> 
> However, one issue still remains unsolved, and I haven't found any patch on 
> the mailing list that would fix it yet:

No surprise there; the drivers in drivers/crypto/ tend to be broken and
are rarely tested before each kernel release.  AES was recently broken
in this driver too
(https://lore.kernel.org/linux-crypto/20260928-for-upstream-caam-qi-plain-keylen-v1-1-6edb56649cf9@free.fr/).

Have you considered just disabling this driver in your kconfig?  (Or if
you are using a distro, asking them to disable it in their kconfig.)

All the crypto algorithms have well-tested (and nearly always faster)
implementations on the CPU already.  So if you disable the driver, these
issues will just go away.

And according to the NXP "i.MX 8M Dual/8M QuadLite/8M Quad Applications
Processors Reference Manual", the ARMv8 cryptography extension is even
supported on the CPU.

- Eric
