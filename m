Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989187;
	b=SOkrvd1HfmeEkIr2296v55oLcu5/CbrmF/uTdtMEtQU4/Jm3b0pS/EKfLkCm/ntj10W4
	 CZOrkfs+WwD6BVccR+B25xS/xwwhxRczydiFO1vNxCLT3hMhue+Z5Omlxcqf6bnSIMoZP
	 nijT/lfUA0cqWQlTdYWddSrsnnUjsGrSu9/6J8XpOKovlSa8fAs15R2xJKAmv8NKcZnat
	 Pxm0aoiy4Fhm9YbrAuhbeuHpiD7mJNV9N64t4nUft3VtkV3A5hWO+pTdGdWWut/q97FGR
	 mAc2YC5V0/kF8IOTGiM1Dj6T6cs/3oT76+z9D4/rY+rFYm5Vlh0CA8Ziq7qs8znMEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8igMfkIiKRsD/1MdnpfQ1ScRhIn94uiGmOBNM5LBRWo=;
	b=IHzVa7FwCTKX/zxo3uz9f+ZOnrvtwrK/igbAd7/0ticUu4SIQwPI8Jl+IyTTS32nei4J
	 p9bqvXthityVQa8d/466Jc4udqgsd4Pgl5I6+6vlWuljRVUdUQjlPFRJTn+5VzqKq2l0+
	 hL6leere5IovQwwAQwP31PzOCrXX8Z0X5IfJh9Eo5yMAkMkguEBO0LMNAYrFdJXzz8OCx
	 PauObFwDBG4E6KlQKyP91Bjyyd2zHe8M+h1NpUrClbzHVjAEckjrt3gUDfGu1ZwKtMX5I
	 ePa3ZNdf/Ni9x3vbnRoaHAAgFvrwWUf2z0f1ep9csRCfdJvfXcW/SpCTzTiUBCA+gag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akur++xH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92274606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 11:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akur++xH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF291F00A04;
	Fri, 11 Dec 2026 11:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989187;
	bh=8igMfkIiKRsD/1MdnpfQ1ScRhIn94uiGmOBNM5LBRWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akur++xHQ2f/jb98XmNONu2F2YaVhJYGXL59MmgQRhX1o3hCLvdC7hy7JfIC6jTek
	 o0tzY4tXXHSfl4HAWUJZS9XcwBrciaKJoZlD0oxEbAZ51XhnRkUIH9/c2n5cgrMVJM
	 6K+klarESfGaTD8K28VTMlFrJ0WwUjnVEmNuCtFrWV7Hz3SkOlnpm5eCNrwhCjnEOv
	 VQSFAJk1sUtPWC6EXCVVS2Ue3Sne9Q3/JM6+0vRqTOZZwpDgxtHF9w7zx/LonVbBkU
	 le+8mPB6TVuGck1yv9v95fVRLeK+TuAdcHRB0/u9bK+62jmV2K6xfZaWQa4ZMt7H9J
	 to5YlZN621Zrw==
Message-ID: <sashiko-outbox-263285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: inside-secure - init ring work and locks
 before the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, "Antoine Tenart" <atenart@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261211112320.958603-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-263075@kernel.org>
 <20261211112320.958603-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 11:39:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: missing MMIO readback flush before
  safexcel_request_ring_irq()
--

commit 19aee7471a17a39bf3bf6bf2d8609b90cd79f43e
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

crypto: inside-secure - init ring work and locks before the IRQ

This commit moves per-ring workqueue, queue, and spinlock initialization
ahead of safexcel_request_ring_irq() in safexcel_probe_generic(), and masks
the ring interrupt and clears the CDR/RDR processed counters before
registering the IRQ handler.

Link: https://lore.kernel.org/r/20261211093327.599174-1-yuanfuxie@stu.pku.e=
du.cn

> diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/ins=
ide-secure/safexcel.c
> index 71b920e17e980..c60f896d5955a 100644
> --- a/drivers/crypto/inside-secure/safexcel.c
> +++ b/drivers/crypto/inside-secure/safexcel.c

[ ... ]

> @@ -1681,6 +1667,28 @@ static int safexcel_probe_generic(void *pdev,
> =20
>  		spin_lock_init(&priv->ring[i].lock);
>  		spin_lock_init(&priv->ring[i].queue_lock);
> +
> +		writel(GENMASK(31, 0),
> +		       EIP197_HIA_AIC_R(priv) + EIP197_HIA_AIC_R_ENABLE_CLR(i));
> +		writel(EIP197_xDR_PROC_CLR_COUNT,
> +		       EIP197_HIA_CDR(priv, i) + EIP197_HIA_xDR_PROC_COUNT);
> +		writel(EIP197_xDR_PROC_CLR_COUNT,
> +		       EIP197_HIA_RDR(priv, i) + EIP197_HIA_xDR_PROC_COUNT);
> +
> +		irq =3D safexcel_request_ring_irq(pdev,
> +						EIP197_IRQ_NUMBER(i, is_pci_dev),
> +						is_pci_dev,
> +						i,
> +						safexcel_irq_ring,
> +						safexcel_irq_ring_thread,
> +						ring_irq);

[Severity: Low]
Should these three writel() calls be followed by a readl() readback before
safexcel_request_ring_irq() unmasks the interrupt?

MMIO writes are posted on PCIe and ARM64 ioremap(), so they are not ordered
against unmasking the IRQ at a separate interrupt controller.

If a ring interrupt was already asserted before probe and fires before those
writes reach the device, safexcel_irq_ring_thread() ->
safexcel_handle_result_descriptor() can read a stale RDR PROC_COUNT and hit
a NULL pointer dereference on req->tfm from the zeroed rdr_req array.

Reading back a register from the device, such as EIP197_HIA_RDR(priv, i) +
EIP197_HIA_xDR_PROC_COUNT, would flush the posted writes before the IRQ is
requested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211112320.9586=
03-1-yuanfuxie@stu.pku.edu.cn?part=3D1
