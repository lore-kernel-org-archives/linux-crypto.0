Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509775;
	b=wPTFb/GKQhRb3d4W8AvFup4RfnpcNEm85FhvLNkKv2I2nKvG27ww0UdnowsK9rBccTe4
	 Faaq2bFwN1CNkeNwq9FG/YOvVLLZdsBGFpAkFVS4ZiaC+3H+1LwRUvQXAtHm70kHkhhB1
	 UqAY+6jkbmzpPRBDKcEOimLIaOk2m15j35G8Fwo5GunDYH9alde6yiUIv6qSAo8L1pQQh
	 QeZbh/buVOOMXO8sfs/0Y4/sHcYHHWGLJnBfNbRAwNHtnJNmvOePYiTuvr7AnBf22qIOI
	 avWtJ/eyosgp2rBbPmLAt0mfhloYLpYpx3I1ctVDMuy0gHQA9yL/0GV1+IS0sq3hQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509775;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1c1w4iumo6trGJhTTn7wLYoc3tkiMzQFL1MaOiCwApc=;
	b=RXmuZVITRIz8PmvihEL7DQVaIZcYr3ld0kW4ykDqEcUMGKYzUzBAOOf41HLIIKOj+GEV
	 8pioEAI+Aj8vRUDTx7kYxcjM5Oa0TyMXcWkt65w/Nfv+2bwrZXE3Mp5kDftP5vH1QX4Dp
	 gGgSOH1gmOH54lZLJM3ByDLxcQ/lMNqAWYd6a6dWRR0oaf7IvNVRv7VfDa5g8fXa+6nSQ
	 DWgtzE1IkZK2WOfxVgxs4U5zSKkWzLIgH5nyS+X3/L3U0RJSTWhVoGVtYzdjhDIlHC4gR
	 VMtUaC0LlEvJv6zLs8W8aXUM1bY6r/HpBc3DNIHSAUqi+QBP1N9wI20cm38G6Ane73w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=kaw31Ra9;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0539606A331;
	Thu, 17 Dec 2026 12:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0539606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=kaw31Ra9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=1c1w4iumo6trGJhTTn7wLYoc3tkiMzQFL1MaOiCwApc=; 
	b=kaw31Ra9nMGsdqLI8hyF5hHG5x/kAG4THi7dGIYUdUoBIQnbej0D38jlkPxbymRx8MIRO1cKDR3
	eql9lXbTbt8RhVgEDIBtlgSPRJef/9GsF3QnjVnPLB1Riag+1pfA0ApcdMbHzx35OiH970W/Am859
	CKkyInt2Oj4scNPX79DHLlgCDdm2TaaBUQ30Efn36UkMcy5IWCh/3i+aDNDcD636zn06YQqIZcamk
	UXDLv/637VCO0GjZ8Md6iC7Cn69R64P81n+sWTh9nd61wKVXj4A+NsnDsfhqLBFDRGYXCumLICRrX
	UngMEvWujBlHkQBTWUv+7yP1P9I+UAd0n2/g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAP0-0000000AK6k-0JMU;
	Thu, 17 Dec 2026 20:16:07 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:16:06 +0800
Date: Thu, 17 Dec 2026 20:16:06 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: mxs-dcp - initialize queues before requesting
 IRQs
Message-ID: <ayPShgRqw7kc72RW@gondor.apana.org.au>
References: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>

On Fri, Dec 11, 2026 at 04:57:58PM +0800, Yuanfu Xie wrote:
> mxs_dcp_probe() calls devm_request_irq() for both interrupt lines before
> the per-channel spinlocks and completions are initialized. The lines are
> started by request_irq() and mxs_dcp_irq() completes
> sdcp->completion[chan] whenever the matching MXS_DCP_STAT bit is set, so
> an interrupt pending at probe time runs complete() on a zero-initialized
> completion and dereferences a bogus wait list in hardirq context.
> 
> The pending status can be left by the bootloader, by kexec, or by a
> previous user of the block: the driver resets the block and clears
> MXS_DCP_STAT only after it has requested the interrupts.
> 
> Initialize the per-channel state before the interrupts are published.
> 
> Fixes: 15b59e7c3733f90ff1f7dd66ad77ae1c90bcdff5 ("crypto: mxs - Add Freescale MXS DCP driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/crypto/mxs-dcp.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
> out-of-tree (its Kconfig symbol depends on ARCH_MXS/ARCH_MXC), bound to a
> virtual platform device with two IRQs, and one interrupt was injected in
> the window after the first devm_request_irq(). Before the patch the guest
> reports "BUG: KASAN: out-of-bounds in complete+0x5f/0xe0" with
> mxs_dcp_irq() on the stack (3/3 runs); after the patch the same run
> produces no splat and the probe completes. Builds with W=1 and default
> options are warning-free.

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
