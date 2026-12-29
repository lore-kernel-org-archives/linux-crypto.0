Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520353;
	b=5i4m3kSqPFFa5YQgFfqKSncySbh28edZGxuJZVrfN+2ytnY55QP7ChWRN7z6C4soPAl0
	 3uHX62iPkVZt7zyQktf2azURJMpIC2QpN0O4m06E/5j8yV3Xk/ddIxRWcJbNblzIjpveM
	 KaY4bcr0ONJkktNQj62HIEUgOfzlwzRd8rV5ryVZ2WnpWqk13CxeCn2hlpgCT7GjVwv8z
	 nXka60qaNvCZPTDYK4HrMorBn758MoHoZ/TKCNvmMH7qxuPdcQGgfI2X1q0tf+J+mCy+8
	 j/ja6EEdysxvKgYNG0gfij+sw558Y8bfMi+1x6icNMyaHlexT+H6y+ezFmHoyreUKgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=01DZVXwuQi+tbRKSu+XfKg9JpZJ0sVda+aQe/EWeEEU=;
	b=jQK0t0Tf7tbJlHD3L2AfMh1FzSs7/GgWyM/c7Xzxx2cTw2fkrntthtqZTQ2poogz14dM
	 bskdPYvD1sXo+TrBepMYBXAWriLCNUe1yhLElpRnCVvJbuJJ5L57zd2BnD512ivwU6A8l
	 Xz0l9QdcUXjOVheHZ6LrGYHWHeGAHYpSw5eGkl6aB6TsP5gOAeOU5hlxHl55DFHXnS11I
	 jIIOlpJcuPd99LPGiUYxzTp1H4TuuKEzO7noxMpDn0/rhTen65qWp/zAmHeEGfkM1V8kw
	 /IarIGD4UazEejOPxrhm8lBZEVsAnEq0Z7qtgYBuhhG90HVrer8oXDKsrO0F+MWpuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awQBrgYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C98606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 04:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awQBrgYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A021F000DA;
	Tue, 29 Dec 2026 04:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520352;
	bh=01DZVXwuQi+tbRKSu+XfKg9JpZJ0sVda+aQe/EWeEEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=awQBrgYF/i5Uuw4tIhu3GPmYYZ7HSbVEy5ZzygPrRpeiBjzjZnTxAaNC5xEcF0r2h
	 NXx/ckv3+3sirbJpYGvpqG+kwIs6TDZsUFvE73s3vxuLzQn3X32RwtzHMTFxC369eW
	 3EAghk1fnzPQiojHv7f+o99bFmFMisxrF+iDYnhm0JgxscK6rSj5mkcJ53ZO4cM+fU
	 s9yZro7oLB6QF5wcLjOhJ/5oraGhnZzZqK6f+PyyZcNPC4fVNhrRJ2Px8O7YoEa6vA
	 6lSbQmoHWjfL+T2Lh6sRzZzXfz2CuVgAcM5MHwFBF7g3opt4z4SbjMB6RLZirEoCDI
	 JDNi/OiB9X9vg==
Message-ID: <sashiko-outbox-291164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: safexcel - disable ring IRQs before destroying
 workqueues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Antoine Tenart" <atenart@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261229044835.2617900-1-0xbeac@gmail.com>
References: <20261229044835.2617900-1-0xbeac@gmail.com>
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
Date: Tue, 29 Dec 2026 04:59:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: safexcel: single-loop teardown leaves cross-ring
  workqueue UAF
- [High] crypto: safexcel: ring reset before quiescing allows DMA to
  address 0
--

commit 61ab0a2518cc37a1c556a8fbe74973f5e798ecb6
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: safexcel - disable ring IRQs before destroying workqueues

This commit disables ring IRQs and clears their affinity hints before
destroying the ring workqueues in the probe error path and both remove
paths. It also moves hardware ring reset before the teardown loop in
safexcel_pci_remove() and defers clock disablement until after the loop in
safexcel_remove().

> diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/ins=
ide-secure/safexcel.c
> index c8b559bf084fc..02611fe58e25a 100644
> --- a/drivers/crypto/inside-secure/safexcel.c
> +++ b/drivers/crypto/inside-secure/safexcel.c

[ ... ]

> @@ -1803,13 +1805,14 @@ static void safexcel_remove(struct platform_devic=
e *pdev)
>  	safexcel_unregister_algorithms(priv);
>  	safexcel_hw_reset_rings(priv);
> =20
> -	clk_disable_unprepare(priv->reg_clk);
> -	clk_disable_unprepare(priv->clk);
> -
>  	for (i =3D 0; i < priv->config.rings; i++) {
> +		disable_irq(priv->ring[i].irq);
>  		irq_set_affinity_hint(priv->ring[i].irq, NULL);
>  		destroy_workqueue(priv->ring[i].workqueue);
>  	}
> +
> +	clk_disable_unprepare(priv->reg_clk);
> +	clk_disable_unprepare(priv->clk);
>  }

[Severity: High]
Can this single loop still trigger a workqueue use-after-free when multiple
rings are in use?

Once iteration i =3D 0 destroys priv->ring[0].workqueue, higher-indexed ring
IRQs are still enabled. On a TRC cache invalidation completion,
safexcel_handle_inv_result() selects a new ring across all rings via
safexcel_select_ring() and queues work onto that ring's workqueue:

CPU0 (safexcel_remove)            CPU1 (ring 1 IRQ thread)
disable_irq(ring[0].irq)
destroy_workqueue(ring[0].wq)
                                  safexcel_irq_ring_thread(..., ring=3D1)
                                    safexcel_handle_result_descriptor()
                                      safexcel_handle_inv_result()
                                        ring =3D safexcel_select_ring() // 0
                                        queue_work(ring[0].wq, ...)
                                          <-- use-after-free
disable_irq(ring[1].irq)

This hits the same slab-use-after-free in __queue_work() that the patch
aims to fix. safexcel_pci_remove() and the err_cleanup_rings path in
safexcel_probe_generic() share this single-loop teardown.

Disabling all ring IRQs and clearing their affinity hints in a first loop
before destroying any workqueue in a second loop would close this window.

[ ... ]

> @@ -1969,11 +1972,13 @@ static void safexcel_pci_remove(struct pci_dev *p=
dev)
>  	int i;
> =20
>  	safexcel_unregister_algorithms(priv);
> +	safexcel_hw_reset_rings(priv);
> =20
> -	for (i =3D 0; i < priv->config.rings; i++)
> +	for (i =3D 0; i < priv->config.rings; i++) {
> +		disable_irq(priv->ring[i].irq);
> +		irq_set_affinity_hint(priv->ring[i].irq, NULL);
>  		destroy_workqueue(priv->ring[i].workqueue);
> -
> -	safexcel_hw_reset_rings(priv);
> +	}
>  }

[Severity: High]
Does moving safexcel_hw_reset_rings() before the teardown loop allow the
hardware to DMA to address 0?

safexcel_hw_reset_rings() zeroes the CDR and RDR ring base addresses without
masking ring interrupts or disabling the DFE/DSE ring threads. When
destroy_workqueue() then drains pending safexcel_dequeue_work() items,
safexcel_dequeue() maps scatterlists and rings EIP197_HIA_xDR_PREP_COUNT
with zeroed ring base addresses.

That triggers hardware DMA to address 0, causing IOMMU faults or host memory
corruption when no IOMMU is active, and leaks the DMA mappings because the
ring IRQ was already disabled before the drain. safexcel_remove() has the
same ordering while keeping clocks enabled across the loop.

Disabling the ring IRQs and destroying the workqueues while the ring buffers
remain programmed, then resetting and disabling the hardware rings before
turning off clocks, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044835.2617=
900-1-0xbeac@gmail.com?part=3D1
