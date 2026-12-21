Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831360;
	b=yRMd5XU+ter2y8SnYQcIrAeQksq0mUNyy4+r1NXuAyQti2I5c4zTuq3YOF2KKGdzIKFV
	 0SMUoiQb0qGAycFLlQ20Q5GTI7hm1m449CMPMmvgjqnnXIeLjE2wEFLvvsg+V0liwsBIv
	 GwgTaxmqzyEzSetLdyafZ5kIIRdj0MHNrnKW++qJXAcCT00jaBUoKhCPcfI96ScMeP02m
	 OOP7FJur85RKIqo6NyiZAdcVinHKeqNCYNs/9Qf6oB08EP9Q/wO7ivWMjorTP3qeHoPmH
	 fp6YPPGJakUoI+dVg8NOj/C9b4wL/xDdkNG5ABmYYkxNQ2JKNC+004yV3IV8Zm5KAmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X4kYBYxCU8HdtkQ4tF83gALk8IMk2k91T8v7k/FXzaM=;
	b=4XIBk/VbZOyflAOiTg4vElVwYwQzz4TxGYRsN0FSKxBQnEYleh0o3DayTe6vO/mx0Vhg
	 NH4EggvcdTEEERVi+gUUPeHdIEyLmVLO8lP42ons1k9YqqH9hxIzuyjqaWVmSmhsgjLRP
	 ELkbvsUXUCwSeSl5xRIRf+E0lKTdJ8EL6scbrFfVCqhkPtOIlOTL6c6EtZOkf57UTDSIR
	 DbrfDRtELAjtKIpJ09Nv+7plFwQQCRRxGM8teLTzK9xswgIpXGzCg9H6a0JxFN53QiRPr
	 LTkXMTBeT1lj8PuujjZCjmcCOoW0tdPngHR6JGsqB1qh7cXRudWvfGHKg1un0mYuJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdZPMeEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A7606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 05:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdZPMeEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A4F1F000D9;
	Mon, 21 Dec 2026 05:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831359;
	bh=X4kYBYxCU8HdtkQ4tF83gALk8IMk2k91T8v7k/FXzaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IdZPMeEzCPoZYeYiawBuSK4xw07MFTbmZOay8eHc5WkV/+ILg3OhBTAI7FDtt+o5p
	 c2D6MhEe/J8GKx9UzvrM4MjfS8kk74wijZctJZCTbE9gpJsAbirBCowre8USsTyhLi
	 KhLhkL/AH8AQPXFo2i2CQb1/jcs9byqqso+5dyxet912Eg2A1V+TKhV4eroNiZIUcc
	 EBA84dJE1Mji8mMzxpFnL1w4OZV41Rp5BppOcWMlg9ofzvcp+YjgeQkhmBUqmSNUPj
	 yY1KyFbcr4A1RwUXYV64j2Pb2cAPCXGWg9uKuasy52J+WGRqfBBrt4Wn71gcEnR/EP
	 GNNWe1BmBI3lw==
Message-ID: <sashiko-outbox-280974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: nitrox: replace smp_mb__after_atomic() with
 smp_mb() after atomic_set()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <179782992658.3852368.3355380315791405700@otcaix.iscas.ac.cn>
References: <179782992658.3852368.3355380315791405700@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:35:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: nitrox: missing release-acquire ordering on
  ndev->state publication
- [Low] crypto: nitrox: commit message omits third modified hunk in
  nitrox_remove()
- [Low] crypto: nitrox: missing Fixes trailer for commit 41a9aca6a2f3
--

commit ac6bde66a011268ae083ec9f3bf8367a9f944f79
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> crypto: nitrox: replace smp_mb__after_atomic() with smp_mb() after atomic=
_set()
>
> Replace `smp_mb__after_atomic()` with `smp_mb()` after `atomic_set(&ndev-=
>state, ...)` at both locations in `nitrox_probe()` (`drivers/crypto/cavium=
/nitrox/nitrox_main.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `drivers/crypto/cavium/nitrox/nitrox_main.c:492`
>
> ```c
>         atomic64_set(&ndev->stats.posted, 0);
>         atomic64_set(&ndev->stats.completed, 0);
>         atomic64_set(&ndev->stats.dropped, 0);
>
>         atomic_set(&ndev->state, __NDEV_READY);
>         /* barrier to sync with other cpus */
>         smp_mb__after_atomic();
>
>         err =3D nitrox_crypto_register();
>         if (err)
>                 goto crypto_fail;
>
>         return 0;
> ```
>
> Analysis:
> LKMM combinator misbinding in `drivers/crypto/cavium/nitrox/nitrox_main.c=
:492,504` (`smp_mb__after_atomic()` after `atomic_set`).

[Severity: Low]
The commit message states that only the two locations in nitrox_probe() are
modified, and the Analysis section lists only those two sites, but the patch
also updates a third site in nitrox_remove().  Should the commit message be
updated to cover all three sites?

> Verification:
> Verified directly against the target source tree; full project build and =
hardware test were not executed in this environment.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a memory-ordering bug introduced when commit 41a9aca6a2f3
("crypto: cavium/nitrox - Added support for SR-IOV configuration.") replaced
set_bit() and clear_bit() with atomic_set() while leaving
smp_mb__after_atomic() unchanged.  Should this include:

  Fixes: 41a9aca6a2f3 ("crypto: cavium/nitrox - Added support for SR-IOV co=
nfiguration.")

> diff --git a/drivers/crypto/cavium/nitrox/nitrox_main.c b/drivers/crypto/=
cavium/nitrox/nitrox_main.c
> index 54b2db6bb5d01..ad791ec0fcc62 100644
> --- a/drivers/crypto/cavium/nitrox/nitrox_main.c
> +++ b/drivers/crypto/cavium/nitrox/nitrox_main.c
> @@ -489,7 +489,7 @@ static int nitrox_probe(struct pci_dev *pdev,
> =20
>  	atomic_set(&ndev->state, __NDEV_READY);
>  	/* barrier to sync with other cpus */
> -	smp_mb__after_atomic();
> +	smp_mb();
> =20
>  	err =3D nitrox_crypto_register();
>  	if (err)

[Severity: Medium]
Does placing smp_mb() after atomic_set(&ndev->state, __NDEV_READY) leave
ndev publication unordered against prior initialization stores?

nitrox_probe() adds ndev to ndevlist before initializing bar_addr,
nr_queues, pkt_inq, and stats.  Because atomic_set() is relaxed, a barrier
after it orders the store before nitrox_crypto_register(), not after those
prior initialization stores.

CPU0                                CPU1
nitrox_probe()
  nitrox_add_to_devlist(ndev)
  ... init ndev fields / stats ...
  atomic_set(&ndev->state,
             __NDEV_READY)
  smp_mb()
                                    nitrox_process_se_request()
                                      nitrox_ready(ndev)
                                        atomic_read(&ndev->state)
                                      read ndev->pkt_inq  <-- stale data

On the reader side, nitrox_ready() uses a relaxed atomic_read() before
nitrox_process_se_request() accesses ndev->nr_queues and ndev->pkt_inq.  A
reader seeing __NDEV_READY on a weakly-ordered CPU can see stale or
uninitialized fields, risking corrupted statistics or a NULL dereference.

In addition, nitrox_pf_cleanup() and nitrox_pf_reinit() in
drivers/crypto/cavium/nitrox/nitrox_sriov.c update ndev->state with bare
atomic_set() calls while freeing and reallocating pkt_inq and ctx_pool on a
device still in ndevlist.

Using atomic_set_release(&ndev->state, __NDEV_READY) paired with
atomic_read_acquire(&ndev->state) in nitrox_ready(), across both
nitrox_main.c and nitrox_sriov.c, would provide the needed ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782992658.385236=
8.3355380315791405700@otcaix.iscas.ac.cn?part=3D1
