Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297223;
	b=YhIrpJPo9eRhS0o+X/smhJ0vAy7zeTv2RpIf1oS6+4xQNW8Pq8bbGGfwBZpRdwqaObJP
	 aegGcsvpN0G9kXYKBNcVyxGJ3AMibSCAbvb1zTs6ZlMjAbRMQVBHXbyhEzHvof7KU9ZgZ
	 DnEEYcsmOG8GHIdZubjeGX0sToaWrlrJOlskmUFCy2+FirFaz1NFRIKu4NI1MP3ooNcpQ
	 FSgk8JmC9TycQT63qye3QVU22yqrHlyZmnLNKhFx4ru4bdJZR4SFox3//rBJzfZ4b8G5X
	 Ix945Fua+H6NwtlQ3WwEI6v0S9Os0wbDxSIUhvHSLbd1YwnRUERbD+gubkE2VEFBepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mn04V5MreVP2zk8gzqnQkKeuXa3ffKAJmfqt5ja6gUg=;
	b=BNjnZ0wrgaPE7NiXFRSlW2mmhxyXp9VhhinOhI/yGDVdck02pB8h1Lv0VYCNyNMxwTAC
	 vCE3Numxx8lDMhKG0JVRrOpbDEK0Cd0d7P1t7HSx35M5tk0K6FocMkHA1zStyTP9QwGYX
	 BFhZIeUz/kw+ZRws+M5WCvlEUgc4HbGwcqAr4ZPKYs3MeGoNekc4oh2Rn0mJHKOQZQRzX
	 ihAHhGvb4UpAB1H6F1Fe/8lzyz3ZiVUjIM98+rNcLNB66YSsbFL0e9VU8cwo/MafUDr1z
	 N/m10ac0FUMCI8K4MXT5lBb3qyuLzZvQEZmg6mg/1B2/KBGmTfcMIk3zPvQAqu6xtEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7rY2SRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FFF606A327;
	Tue, 15 Dec 2026 01:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7rY2SRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722F61F00936;
	Tue, 15 Dec 2026 01:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297223;
	bh=Mn04V5MreVP2zk8gzqnQkKeuXa3ffKAJmfqt5ja6gUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m7rY2SRnZbFFMDo488e53A2CFv2Uai6stwyIO6X8ahdKbz7mTEhhRfNTMBrcjXNo+
	 CS8edkaYGfOSnLN4OXNwk+EKbRw0JSN+/9y0WBpnGY5OALbmNZMP9KsK3obegHO99b
	 ZwdFtNP5H5SdPj/LbqhURbzMvQknWPK6iPUPotx65IOz0mpu8ol3BAQUC7Ke90SIwZ
	 INLvYpEXQ2xhfqOMRvmzZI+ZkQ4C7j8SOxdszR/4HNgZj9hRujE1AAzYbze3fDtF1P
	 AbW/tV0xJGWfCbpG65+C5WkwLNh9vGEn8Ps28Cs9MU5RTAALa8lk3YGP833j5H0QZ7
	 RbSxVKmp+Gbhw==
Message-ID: <sashiko-outbox-269745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] crypto: qce: Configure Crypto6 before issuing
 data DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 01:13:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: qce: missing MMIO readback before DMA in
  qce_start_dma()
--

commit 837829f9cd4fed1893f1daacf86bc0226df967df
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Configure Crypto6 before issuing data DMA

This patch initializes idle BAM pipes during probe for Crypto6 devices and
adds a shared qce_start_dma() helper that calls qce_start() before
qce_dma_issue_pending() on Crypto6 while keeping the existing order on
Crypto5.

> diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
> index 8bf11b306c981..60ec85d3f7785 100644
> --- a/drivers/crypto/qce/core.c
> +++ b/drivers/crypto/qce/core.c
> @@ -72,6 +72,24 @@ static int devm_qce_register_algs(struct qce_device *q=
ce)
>  	return devm_add_action_or_reset(qce->dev, qce_unregister_algs, qce);
>  }
> =20
> +int qce_start_dma(struct qce_device *qce, struct crypto_async_request *r=
eq,
> +		  unsigned int type)
> +{
> +	int ret;
> +
> +	if (!qce->config_before_dma)
> +		qce_dma_issue_pending(&qce->dma);
> +
> +	ret =3D qce_start(req, type);
> +	if (ret)
> +		return ret;
> +
> +	if (qce->config_before_dma)
> +		qce_dma_issue_pending(&qce->dma);
> +
> +	return 0;
> +}

[Severity: Medium]
Does qce_start_dma() need an MMIO readback from qce->base before calling
qce_dma_issue_pending()?

All three qce_start() setup paths end in qce_crypto_go(), which writes
REG_GOPROC with writel() and does not read back from qce->base.
qce_dma_issue_pending() then calls bam_start_dma(), which writes
BAM_P_EVNT_REG on the separate cryptobam MMIO region.

On arm64, MMIO regions mapped by devm_ioremap_resource() use Device-nGnRE, =
so
neither writel() nor the wmb() in bam_start_dma() guarantees that posted QCE
writes have reached the QCE peripheral before BAM advertises the descriptor=
s.
If BAM starts before QCE latches REG_GOPROC, the crypto request can stall.

Commit "dmaengine: qcom: bam: Initialize idle pipes from slave config" in
this series adds a readl() of BAM_P_CTRL in bam_chan_init_hw() for the
reverse BAM-to-QCE ordering.  Reading back a QCE register on qce->base befo=
re
issuing BAM DMA would enforce the symmetric ordering here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-codex-qce-=
dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com?part=3D4
