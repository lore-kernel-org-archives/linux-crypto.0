Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456187;
	b=3i7YGWemLNIYoL8B2SEPRZVH6rL55ZRPu/K2GecpOygUolk43gtWx7JG1EtPX/21ATe1
	 5Ia+EeucMektcOh5A5joGJWLEsMB2E9pLsuPuAMQH5lYpQq1w79FpVVEbHnbv8/5ba5lD
	 4V8p4hAd3bIQiVmj2W5dbrw25hsjqOZb7zjbRSjcVy8he8H7GHbL4509NEI/+taBhApmK
	 iMv0wQFMg1rHnXDmoUb5UXcmAE/fkmu9ZjjcdXArej3bSLNa4vEs0bweSmqOaKM5EEu3t
	 rH81S7Up3PQxcqrRsWqBfti7DEYrcjvKilVJB4sfoXIJGEOAXwEYvJM/aj/43T9zAYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n8ceP7L54DR8ixxH1URU03bF66fX0Gjp1KFpAhIxS7E=;
	b=IbunE3aYxtglk4ZmJ+K4oXLUJcrJ4vVPwlLW+BW7/nQtYl5tVkE0yt09hyhJLu/eOmYE
	 8/TLrkqT+MXpeQR+9HpBJt6QoEL+3oic4ctYd+2EiaTfYVjjYbgYbWDnWRz0A8D1LK6kX
	 zWGYdZ4EKPlcecEw1mhCEV8Jr6NlCVtdbBY8Se+obBRmhOMTJrJvuumR59/dgHsjtbhxr
	 xvuThMQ3zIZSZr2DfHN5UATRFEzh6YeSCbd1lGcK43egWTtP+Fa2JxV5qSkypYcubuinr
	 DYj+iFcs9xRy4uUfXb1tcMzGTTic2BeTWpXk0pVtxuvfx/KUbR05JSrQ9WD0Lg4HBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWfW84v4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FDE606A68F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWfW84v4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F111F000D9;
	Mon, 28 Dec 2026 11:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456186;
	bh=n8ceP7L54DR8ixxH1URU03bF66fX0Gjp1KFpAhIxS7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CWfW84v47Fw58TTb3nlJjjlIMrHERZtGvEC40AcOes6D6lw+f4XgyljevF3KhnNXb
	 36LHnoGEwm/TarvBXSI5pCFQJRCN8r9Qx07Fu6OuSTLfBXnTulPmhS9pvkgNSNnUld
	 oCBG3zok0AIc9/Ve5zyah7m2afew3WNxAUpEsbgi/K6KnBszBOI5gkOMDRwmV4e6KB
	 L7QD8trDzh1JZrrZw2rcLyEHgiBrhq24xRrf87P5qD+6+99Spyh2H7gIxRwnq+ke2S
	 lmv0ZWE180q1ltfnPunAsr7pWZpVELV90B443FCjhU+lr+YbPQv8kvSgEJS0BUKYK/
	 ahAVnP5XYJ77Q==
Message-ID: <sashiko-outbox-290279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 24/25] crypto: sa2ul - report SA engine hardware
 revision
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-24-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-24-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:09:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sa2ul: sa_ul_probe() logs version before deferrable
  sa_dma_init()
--

commit 40229eae4403e5d550ffd8f8be56622d01cf40f6
Author: Manorit Chawdhry <m-chawdhry@ti.com>

crypto: sa2ul - report SA engine hardware revision

This commit defines the SA_REVISION register offset and its major/minor
field masks, reads the register in sa_ul_probe(), and logs the decoded
hardware version with dev_info().

> diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
> index fb4d9ada7aa76..484c1c7228817 100644
> --- a/drivers/crypto/sa2ul.c
> +++ b/drivers/crypto/sa2ul.c

[ ... ]

> @@ -2475,6 +2476,11 @@ static int sa_ul_probe(struct platform_device *pde=
v)
>  		return ret;
>  	}
> =20
> +	rev =3D readl_relaxed(saul_base + SA_REVISION);
> +	major =3D FIELD_GET(SA_REVISION_MAJOR_MASK, rev);
> +	minor =3D FIELD_GET(SA_REVISION_MINOR_MASK, rev);
> +	dev_info(dev, "SAxUL_VERSION: %u.%u\n", major, minor);
> +
>  	ret =3D sa_init_mem(dev_data);
>  	if (ret)
>  		goto disable_pm;

[Severity: Low]
Can this dev_info() spam the kernel log on deferred probe?

sa_dma_init() runs afterward and requests DMA channels with
dma_request_chan(), using dev_err_probe() to suppress -EPROBE_DEFER
noise.  Each deferred retry re-emits SAxUL_VERSION, and permanent probe
failures still print it.

Moving the dev_info() call after the deferrable and fallible probe steps
would avoid duplicate and spurious log messages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D24
