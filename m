Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842885;
	b=mXNCFivwfO+htt1Dc3uyT4MhqxZsCpEXuJWk56AajcJn21cy64p3MrZizMDEO/E4aQh/
	 sbcH4P0AZQgowlTmepBm5YWrFbgh3t2f1h/e16GKXzXD2KhMWdzlHyWTr0w9QfGHyU6so
	 thJ0QLKNO4veRgz1Nkimg6Y3SdJHuUsI3GHnHks1kbUdORB7eDnqFNxAKTmCd9Vsy0K47
	 pT2zG7VHEuP8PIarzo0R0m8YnLpXBsktn/e+A2TWP1mnx3VHpn3mdkugi9o01sNTooKOS
	 YFxg/ErX/+niJZ5QOUTjkaB+A7/IAiMsq4uio53FS/fbaOav2r4fMKT9mm8HXFg9Ojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mFJBOKJdoa6swF/MPpG3cnmc2FS3q9SHIR5AAKe674=;
	b=mX8O67qLlgve3hMkjxlEAPVhydTcVgfQ/5eJNn0ToI6bRQbBDqXSdchrS2m2GUFHWe4G
	 DgFWMoqi2pZ2Dt4NQWUnWYTQ3payv9rWP7v5aCr+PSnxvvQSBnHBWIErg9lNbsz0xCLN3
	 fc4NUE+aSsirwgeZ+LtkxggY6XIju5lnzEL89cX8GOUnA2o62aHh47XmxhYLj10BxTx4n
	 xsFSD0/ru6dm2BRH65VTaUWYFG53hdKToA4/klTkij0zylTGw7T4gJjG6FUl3IYWMVN0/
	 hkz0x2SlS2lMifPT/e90I46lI3qqAlidLVNCnutBBdwCgGbgqdCho/OyAsGzMRtueSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPqYxJ88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4D1606A33B;
	Wed,  9 Dec 2026 19:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPqYxJ88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC3A91F00936;
	Wed,  9 Dec 2026 19:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842885;
	bh=/mFJBOKJdoa6swF/MPpG3cnmc2FS3q9SHIR5AAKe674=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CPqYxJ88UqX7x/md/ZVbbQ4QfxpZ8v+0axIIbiUNvJa9GvCKcdiufZvKNY8RLPxgS
	 RKmpDeaWTpT+a+YFUQ8ILEsKPF8WdUptAMQ+4Vi7xt1Wt8QJdULyC11SK345AFdYQM
	 dXBGkDCbE4QH4hHJReXFlopPhdvj7lJjeVYaZBx2kjxVW81sTguoS09PfsmXJ4Fv1A
	 oTstzgJTI2S3KQHlCBCZgUjhiSVZNP8gc7yQMQbtsUfU3zY9rrKcPK/Kl6J9esUFjp
	 qgYimwvGCgO/MLSXwmIXWNG55+ENVtP74+ySqvWHPGkyTW+Npavf5DmaPO/gKT5qaM
	 8Rw/qzrFAJtng==
Message-ID: <sashiko-outbox-259414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] crypto: qce: Limit SM8850 revision 2 BAM FIFOs
 to 4 KiB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-1-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-1-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 19:01:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: qce: qce_dma_configure_fifo() misses SM8850 rev 2
  without socinfo
--

commit 4af4ef78fbc096499ebbd80b0dde6ab7b9ecd81d
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Limit SM8850 revision 2 BAM FIFOs to 4 KiB

This commit adds per-channel BAM descriptor FIFO sizing via
dma_slave_config.peripheral_config and configures 4 KiB FIFOs for QCE on
SM8850 revision 2.

> diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
> index 0df06e2903f06..7ec08218f6f08 100644
> --- a/drivers/crypto/qce/dma.c
> +++ b/drivers/crypto/qce/dma.c
> @@ -5,10 +5,43 @@
> =20
>  #include <linux/device.h>
>  #include <linux/dmaengine.h>
> +#include <linux/dma/qcom_bam_dma.h>
> +#include <linux/sizes.h>
> +#include <linux/sys_soc.h>
>  #include <crypto/scatterwalk.h>
> =20
>  #include "dma.h"
> =20
> +static const struct soc_device_attribute qce_crypto6_r2_soc[] =3D {
> +	{ .machine =3D "SM8850", .revision =3D "2.*" },
> +	{ }
> +};
> +
> +static int qce_dma_configure_fifo(struct device *dev, struct qce_dma_dat=
a *dma)
> +{
> +	struct bam_fifo_config fifo =3D { .desc_fifo_size =3D SZ_4K };
> +	struct dma_slave_config cfg =3D {
> +		.direction =3D DMA_MEM_TO_DEV,
> +		.peripheral_config =3D &fifo,
> +		.peripheral_size =3D sizeof(fifo),
> +	};
> +	int ret;
> +
> +	if (!soc_device_match(qce_crypto6_r2_soc))
> +		return 0;

[Severity: High]
Can qce_dma_configure_fifo() silently skip the 4 KiB FIFO limit on SM8850
revision 2 when qcom-socinfo has not registered yet?

soc_device_match() returns NULL both for a non-matching SoC and when no
soc_device is registered yet.  CONFIG_QCOM_SOCINFO defaults to a module on
ARCH_QCOM and its device is created dynamically by qcom_smem_probe(), so
QCE can probe before qcom_socinfo_probe() runs.

CONFIG_CRYPTO_DEV_QCE also has no dependency on CONFIG_SOC_BUS or
CONFIG_QCOM_SOCINFO.  When soc_device_match() returns NULL on SM8850
revision 2, both BAM pipes stay at the default 32760-byte FIFO size,
reintroducing the SMMU fault and DMA completion hang.

Since SM8850 already uses the distinct qcom,kaanapali-qce compatible,
should this ensure socinfo support in Kconfig and return -EPROBE_DEFER
until a soc_device is registered?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D1
