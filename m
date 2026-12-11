Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984350;
	b=MGZrSgVL7ARXZVgrGdNU72o7d4sCA0NJqEBVqiWRaTM6z82TFlYkn5G2+FhcPbQyuyTf
	 J9mq+dvgBoFzbNmg8+fpvlMr6EYSXsMULW9ijJM3HA1AfPTi0YW6qopJEKsbTW6TQQeb/
	 hfe5ORxVzOAkmBHh/Qii1D72tyRzeQSz0eVDrJmuohA8Gfi6n/efrNsperTSi7xaklDm9
	 NMt70wenD1r6c8W9meCuQPZLVuYZ96wmdlCt3MaXCCUdJ+bMTXWT3SOYiBFJKsJkD2Zn+
	 SGLrIsWnL+vxc2ZtiFnRpY4rzmrar6QviGooD+9dFHCIIzjho/kZs44EaomBJfU2Zvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jvotwd3dVEDRItwV4+s5u8GfQnL+S4GvMQ46JenWGuI=;
	b=NDwm6yd7wGl3QgBeYrOrcLWAU8eg+ustGA+63c3PG+4HE/1TNoa4UYv61r3t+bQtrrK7
	 bimzTZZgpMQggHLglH1no5A8n9dHY+4rP9hEcNVSoYZlx7+A8DeuuMXlxpBvzCsx80IBa
	 ljo7WQwQvBuGM97zrhueeZAnVoZ4N6HQ2+ODPG15C5syA2YJA6y5IkUmZ6Fxx1e6KjCwe
	 YorEFS1dhniuw9/TCeehUz04BFRi+LOrcm/ioVlgpP3YP69kLOTp/hQIMkM6YV4RAD3OX
	 vZ88jESepzRtuT7UKUc/4HpmMye5n0VkWj6tm0vuKTvoDSLgNnHTrzqwi86bFTjrUmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFUHSMGS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D46606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 10:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFUHSMGS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3771F0092B;
	Fri, 11 Dec 2026 10:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984350;
	bh=Jvotwd3dVEDRItwV4+s5u8GfQnL+S4GvMQ46JenWGuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EFUHSMGS6iDZ7nBkukqJY6sxDs4TBDg6LgTwVjxNxJ7ooNpPzeA8/lbTtvfSOcTOQ
	 3F+36jJRFZmAUq/JgXdHSEQlXq2+zaOtCWUE9+FCo6r5VdSVWI7McuH0qsaQJjF89x
	 E72a/qFrV6ec70mOUN0IVNm0h0IDg+T0WEBfITl9Bz+3RZjwJnhlvU7YTdA7t40k5B
	 UDu4Ty4HFQosm3sZn4yLpcX7u6Dd72/9Q0445bfXoMNtZXgSOVCqoGiNwRCOP+4yKg
	 HL2epa8ozlx5A1JeViwcV9hS1r74WQxnwUzXMUaaWdNZVYE8zllSDGJYXmqouXOXb+
	 6ZXcI8p9DSt1w==
Message-ID: <sashiko-outbox-263075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: inside-secure - init ring work and locks before
 the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, "Antoine Tenart" <atenart@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261211093327.599174-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093327.599174-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:19:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: inside-secure: early ring IRQ still crashes before
  safexcel_hw_init()
--

commit 853eeb4e06077a21ae30c56a651cd76202a55000
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

crypto: inside-secure - init ring work and locks before the IRQ

This commit moves per-ring workqueue, work item, crypto queue, and
spinlock initialization ahead of safexcel_request_ring_irq() in
safexcel_probe_generic().

> diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/ins=
ide-secure/safexcel.c
> index 71b920e17e980..c585646ea9d2f 100644
> --- a/drivers/crypto/inside-secure/safexcel.c
> +++ b/drivers/crypto/inside-secure/safexcel.c

[ ... ]

> @@ -1681,6 +1667,21 @@ static int safexcel_probe_generic(void *pdev,
> =20
>  		spin_lock_init(&priv->ring[i].lock);
>  		spin_lock_init(&priv->ring[i].queue_lock);
> +
> +		irq =3D safexcel_request_ring_irq(pdev,
> +						EIP197_IRQ_NUMBER(i, is_pci_dev),
> +						is_pci_dev,
> +						i,
> +						safexcel_irq_ring,
> +						safexcel_irq_ring_thread,
> +						ring_irq);
> +		if (irq < 0) {
> +			dev_err(dev, "Failed to get IRQ ID for ring %d\n", i);
> +			ret =3D irq;
> +			goto err_cleanup_rings;
> +		}
> +
> +		priv->ring[i].irq =3D irq;
>  	}

[Severity: High]
Can an early ring interrupt still cause a NULL pointer dereference here
before safexcel_hw_init() runs?

safexcel_hw_init() does not mask EIP197_HIA_AIC_R_ENABLE_CLR or clear
EIP197_HIA_xDR_PROC_COUNT until after this loop.  If a pending RDR
threshold interrupt survives kexec or unbind/rebind, the IRQ thread can
run immediately with a non-zero processed packet count:

drivers/crypto/inside-secure/safexcel.c:safexcel_handle_result_descriptor()=
 {
	...
	nreq =3D readl(EIP197_HIA_RDR(priv, ring) + EIP197_HIA_xDR_PROC_COUNT);
	nreq >>=3D EIP197_xDR_PROC_xD_PKT_OFFSET;
	nreq &=3D EIP197_xDR_PROC_xD_PKT_MASK;
	if (!nreq)
		goto requests_left;

	for (i =3D 0; i < nreq; i++) {
		req =3D safexcel_rdr_req_get(priv, ring);

		ctx =3D crypto_tfm_ctx(req->tfm);
	...
}

Because priv->ring[i].rdr_req was just zero-allocated, req is NULL and
crypto_tfm_ctx(req->tfm) crashes the kernel.  Even if nreq is zero, an
early interrupt races with safexcel_hw_init() on the ring status and
interrupt registers while the rings are being reset.

Masking ring interrupts and clearing EIP197_HIA_xDR_PROC_COUNT before
calling safexcel_request_ring_irq() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211093327.5991=
74-1-yuanfuxie@stu.pku.edu.cn?part=3D1
