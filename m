Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830424;
	b=OBr2dWXWBSHNhCf4Rg0yL8CPT4+VtMM7saoesoSfpBMIZr8oUgtYYe0wVQ08LatoFIR8
	 OD9nT05FARhUGei9f7HXYtdoHbYa0vaMJ2ixOrz3fKB9FzNERqXpvJfgk5XP8AaMkahrT
	 xzxwi1Gn9rwEhgQFi3P6gJxi2KmmzJDyKED9zE2403d430BzjdujNrdN0qq2J+Iiq0rC7
	 XMmap1dFMNt1k9/0jP/MmDA85A0Ii9r63/v9cpX3wgIyM0VV2cvzT7WNgU16NyQT8v7Dz
	 IekbJc259PLJGAyDN29LWnk9yWourmbgYvvLI6320tOLWBffVXaxVIhvkPBy7J+cLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=orlwmuxWfl06L8GY8k+A/84WduRDjJjY2ckWQj43zAg=;
	b=E3rIaGTkFQc7bnAArdX2ERKJ4UY3OrVlJ49P+fwhH79YxgOYvXlRIzo/geHvNJeco0/B
	 4rPqLqxtgYG7S8YBiJPNMvKLx2d0YyE+qA9lq+BgYxMxzKijhcOqHnmUxFoheOypVifwn
	 o0zOsh//E7VN+oQxLfdPzvupOSpGflHJtJ0iy9dcRJiKR03+8StbsdAgzQRCKApDVG6sZ
	 DEs4diRL09+ePQo3NV5kTPscOKoEKzu2WpMhkNp5DiJ8dg1FgtqQb5N3IIp4NDyvNp6ek
	 Sl2ONcp7koUqwzbyU+30uNyKbaYwK1yUaEoYfsw6/03YZYAIDJr7/JwvCIw4z2uMJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXHESHqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BDC606A31D;
	Wed,  9 Dec 2026 15:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXHESHqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21841F00936;
	Wed,  9 Dec 2026 15:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830424;
	bh=orlwmuxWfl06L8GY8k+A/84WduRDjJjY2ckWQj43zAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HXHESHqrZta4H5PByZKBLMHtI7370jRw/0UyPKj5n+7NgUmhlNuy7KOObKG3FnQUf
	 uo8PJ7kkjzjz9Qe+rVbGgBfJqJniLIqy9R2kIwFVRPKZ3Z9aL86n3SmGT6u7YYg7M7
	 4KssgHS8jkGNh8WWom2xR5usNna4erz8UaFAu76JiWWDXi05z9SouAqMMhjxP8zEZ7
	 gTlm8dZFZFjiE5cWxUuudlRMff37/Vp5vBlV7ltp5l8mlTRE8tQyYdIGKs7xJEwAW4
	 l/VJ/8yP/LhJRLrhNl2bqM+BcJ9hpsEUcRdDi/WGeRRGnWc/oxGZCLS4tnTADqWUeH
	 94b68LkvHBn1A==
Message-ID: <sashiko-outbox-259058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 11/11] crypto: qce - Communicate the base physical
 address to the dmaengine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Vinod
 Koul" <vkoul@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Thara
 Gopinath" <thara.gopinath@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Udit Tiwari" <quic_utiwari@quicinc.com>, "Md
 Sadre Alam" <mdalam@qti.qualcomm.com>, "Dmitry Baryshkov" <lumag@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Stephan Gerhold" <stephan.gerhold@linaro.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Mukesh Kumar Savaliya" <mukesh.savaliya@oss.qualcomm.com>, "Kuldeep
 Singh" <kuldeep.singh@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>, "Peter
 Ujfalusi" <peter.ujfalusi@gmail.com>, "Michal Simek" <michal.simek@amd.com>, "Frank
 Li" <Frank.Li@kernel.org>, "Andy Gross" <agross@codeaurora.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-crypto@vger.kernel.org, brgl@kernel.org, "Bartosz
 Golaszewski" <bartosz.golaszewski@linaro.org>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-11-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-11-06fa78ed43f7@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 15:33:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: qce: rxchan BAM UNLOCK races with
  qce_dma_terminate_all()
- [Low] crypto: qce: duplicate qce->base_phys assignment in
  qce_crypto_probe()
--

commit 4fcee1cf59cd73b8f5d581c9d179be211cb6122c
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - Communicate the base physical address to the dmaengine

This commit initializes qce->base_phys before requesting DMA channels and
passes the REG_VERSION physical address as the BAM pipe-locking scratchpad
via dmaengine_slave_config() on dma->rxchan.

> diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
> index 198b826a79744..cdd1abd9e0a1b 100644
> --- a/drivers/crypto/qce/core.c
> +++ b/drivers/crypto/qce/core.c
> @@ -290,6 +290,8 @@ static int qce_crypto_probe(struct auxiliary_device *=
auxdev,
>  	if (ret)
>  		return ret;
> =20
> +	qce->base_phys =3D res.start;
> +
>  	ret =3D devm_qce_dma_request(qce);
>  	if (ret)
>  		return ret;

[Severity: Low]
Should the existing qce->base_phys =3D res.start assignment later in
qce_crypto_probe() (right before devm_qce_register_algs()) be removed?
Neither res.start nor qce->base_phys changes in between, leaving a
redundant store.

> diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
> index f6a8584eaeffc..df45219603410 100644
> --- a/drivers/crypto/qce/dma.c
> +++ b/drivers/crypto/qce/dma.c

[ ... ]

> @@ -108,8 +109,17 @@ void qce_write_dma(struct qce_device *qce, unsigned =
int offset, u32 val)
> =20
>  int devm_qce_dma_request(struct qce_device *qce)
>  {
> +	struct bam_config peripheral_cfg =3D {
> +		.lock_scratchpad_addr =3D (u32)qce->base_phys + REG_VERSION,
> +	};
> +	struct dma_slave_config cfg =3D {
> +		.direction =3D DMA_MEM_TO_DEV,
> +		.peripheral_config =3D &peripheral_cfg,
> +		.peripheral_size =3D sizeof(peripheral_cfg),
> +	};

[ ... ]

> +	ret =3D dmaengine_slave_config(dma->rxchan, &cfg);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to configure the RX DMA channel=
\n");

[Severity: High]
Can qce_dma_terminate_all() reset dma->rxchan and drop its trailing
DESC_FLAG_UNLOCK descriptor before the BAM pipe lock group is released?

Configuring dma->rxchan with peripheral_cfg enables BAM pipe locking, so
bam_start_dma() brackets rxchan transfers with DESC_FLAG_LOCK and a
trailing DESC_FLAG_UNLOCK descriptor.  However, qce_dma_prep_sgs() passes
a NULL callback for rxchan and relies solely on txchan for completion.

CPU0 (txchan)                     CPU1 (rxchan)
-------------                     -------------
                                  bam_start_dma()
                                    queue DESC_FLAG_LOCK, data,
                                    and DESC_FLAG_UNLOCK
txchan IRQ -> vchan_complete
  qce_skcipher_done()
    qce_dma_terminate_all()
      dmaengine_terminate_all(rxchan)
        bam_dma_terminate_all()
          !list_empty(&bchan->desc_list)
          bam_chan_init_hw()
            bam_reset_channel()   <-- BAM_P_RST drops unlock descriptor

Because txchan and rxchan are independent BAM pipes, txchan's completion
callback can run before rxchan's IRQ retires bchan->desc_list.
bam_dma_terminate_all() then resets the channel and flushes rxchan's FIFO
while the lock group is still held, risking a wedge of the QCE/BAM engine.

Even if bchan->desc_list is already empty, qce_async_request_done() calls
pm_runtime_put_autosuspend(qce->dev) without waiting for rxchan's unlock
write to REG_VERSION, allowing clocks to gate while the unlock is in
flight.  Waiting for rxchan completion before teardown avoids both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-qce-c=
md-descr-v25-0-06fa78ed43f7@oss.qualcomm.com?part=3D11
