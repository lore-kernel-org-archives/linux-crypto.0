Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958877;
	b=0ZSK6p7EWsWXVepRtPVr0QPM9DNb7b46W8NwtAVavDYRX4u8mlG7Kw15IScTZPXpBuNC
	 V4P/mim6oUZRG2w1nAVZNS/qHoH+44ox6etKpSlL7fe4Bqsr06NDZj9lf5Scm3fxlHyOb
	 NOVDd+v8R/MNdh9ZIfgQI2NZH+XKs/bCrZOBLo+lKES1M63RIjZLwWXC2bZZuBWCKUgN/
	 2a20OEnnxPUqR/tiZ+2t81DnJvInDIrQIFHSBwqc+nG8pD/wlEDoGhAKa6SAszm89JbmE
	 TntKwpuTu7S2ESCTcaXqPxAx10rEhuz91HO4QK7oGjcVhTz0bVlbjSYqQ7rVOiSt22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MPvOHYfEKDV0kHMTF/K4kUfxH25TfFxTrBOeulgs5Go=;
	b=Kfw7S1d/lXnJBzxEAoxvwm+D+2Ht8XvVBSbxQd3cTc7EUrteElbx0nAham7uo3/FRrZT
	 YdV6azXfUsPigcxZqKOs2LLA9tTMBdE15PnuYShfDBMxI/7toCnjZj/3F8V6d17w7OedG
	 rjo1o28z4+p5ahWDBEP/IBYwT8dboVi010AkCYZL+UBFVqa7JM2ffifyJcIYiWx14ZB6x
	 6vT/AX47XPDgDhWef0NuiKL792jghwBFCNnRYMVcWgthdXkW4zFWgohn3u4QjSqvmWVzs
	 MaXXjkJS7in744Xjd1jwKiEbReiC9L8aMBbv14rHV3Tqxm0yhUcIowxshNdBFkc7iBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFvcSks9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FED606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 03:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFvcSks9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09F8D1F0093B;
	Fri, 11 Dec 2026 03:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958877;
	bh=MPvOHYfEKDV0kHMTF/K4kUfxH25TfFxTrBOeulgs5Go=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fFvcSks98odnuzRrsqD9WeJdGCwdoycG2VJ+EXsHI+yjBD+UHSyTRRxlZvWxHIMIM
	 MPSuU+MmCKrCbc4XzyfMIoYLEHbeHmOoR6kUJxxAPmfnt6G8FGBMpseNXC17Xm68P2
	 svMQSciEo901slvbHKEzCZKPujE44ESn7HzAZics5rrtPTWVblwkzv8DQG7kCqWVOE
	 JkV2cr/cF3nO3lUQWBpK0WE+ZSk7ewYLpO/M76C172bHxNKK1fpQgGTQITdv0zWW8x
	 JO7uG1krHZVv1tUjZfZxaUlNxtKm1YyaY+dNcbos+blSaXlkzPOvIqJ3t/cyTRK26E
	 WvKuRAU1uPYfg==
Message-ID: <sashiko-outbox-262438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: ccp - Reject PCI BARs that do not cover the
 register window
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>, "Tom Lendacky" <thomas.lendacky@amd.com>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, "Bin
 Yu" <byu@xidian.edu.cn>, "Cheng Wen" <wencheng@xidian.edu.cn>, "XinCheng
 Wang" <26031212453@stu.xidian.edu.cn>
In-Reply-To: <20261211030519.22853-1-23159100078@stu.xidian.edu.cn>
References: <20261211030519.22853-1-23159100078@stu.xidian.edu.cn>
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
Date: Fri, 11 Dec 2026 03:14:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: ccp: sp_platform_probe() ignores
  ccpv3_platform.io_regs_size
--

commit 99964c3eb648c9a46a6b92873373164151a15eca
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

crypto: ccp - Reject PCI BARs that do not cover the register window

This commit records the required MMIO register span in each CCP version
descriptor and validates that the PCI BAR is large enough to cover it in
sp_pci_probe() before mapping the BAR.

> diff --git a/drivers/crypto/ccp/ccp-dev-v3.c b/drivers/crypto/ccp/ccp-dev=
-v3.c
> index d92de4ad31ac5..8a45f34bda4c5 100644
> --- a/drivers/crypto/ccp/ccp-dev-v3.c
> +++ b/drivers/crypto/ccp/ccp-dev-v3.c
> @@ -589,6 +589,8 @@ const struct ccp_vdata ccpv3_platform =3D {
>  	.setup =3D NULL,
>  	.perform =3D &ccp3_actions,
>  	.offset =3D 0,
> +	.io_regs_size =3D CMD_Q_CACHE_BASE +
> +			CMD_Q_CACHE_INC * (MAX_HW_QUEUES - 1) + sizeof(u32),
>  	.rsamax =3D CCP_RSA_MAX_WIDTH,
>  };

[Severity: Medium]
Does anything read ccpv3_platform.io_regs_size?

sp_platform_probe() calls devm_platform_ioremap_resource(pdev, 0) without
checking resource_size() against ccp_vdata->offset + io_regs_size.

With a truncated ACPI or DT resource, ccp_init() accesses MMIO past the
mapped window (up to CMD_Q_CACHE_BASE + CMD_Q_CACHE_INC * 4 on arm64),
leaving the platform half of 970e8303cb8d ("crypto: ccp - Use devres
interface to allocate PCI/iomap and cleanup") unfixed.

sp_platform_probe() could fetch the resource with platform_get_resource()
and validate resource_size() before mapping it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030519.2285=
3-1-23159100078@stu.xidian.edu.cn?part=3D1
