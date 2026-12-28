Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456150;
	b=casn/eNjm4iPNYaNxmti0IZDqM2pmD5kA2gIcR7l9/6haKce2QfZIue9jIrMoAlRafyw
	 23QRIIFUNbOioiOdU3ZBMPh/6cKInf7sXPcdAYES0VJjW/MZjcJqWo/GHLzTs+XGz/DeF
	 ifFu1r8fkwqcS6y5/VCIMy/LLoW11nW5nPoqwyTRAO20MnRGx3Uam8EjqKzorm2R5mQuM
	 Ro/nlFbpkrDQ5OUim/jyZbu6GC+Mi3Qsp7OAbEw7v5A/OkUYJpdn2+6hSg+ilYhdPaDad
	 CJCPDjBfNaJ0dwCsC8BP2Y4xOKPtbb2XxulS9pEQl9shdwoadHym2p0LPrhvssAei4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iA9zn0RSGa7g3J9MuL32ZJD/wXRG/ObQF6PcqUqBwZk=;
	b=B0cQPUH8r+12HdXFqPWje5cjyMUM8EImepfU9kx0qLZd+Sv77fnwSb3Q6Vo0xsIda8Xr
	 FQ1GvbbndzFNW2ibW5uje/kgo1n2vCX+9+X/BIWohifTL1C9GV6WuNkNU7XhR7Hp6WIy+
	 Em6aeWcSky+gOewbo+IVim5Cl19jQtxauBmY/+QnGJJlFtRHeRXA4fiGbxUPnAilD5k6H
	 japXZUpuSPMAP/KVCQgVuiF3pptC9Jmc8Yj0ay7Zv14zyKDfgMPcvC1yR/XyUnITInoaq
	 ox7Rh56uVOmUXN4RqDcvYaNhLECfg7Uup9qc7iQRmgH9dUAZiQ57iQlJCvuWpaXzsLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgFSG+Ff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9230360A260A
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgFSG+Ff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD431F000E8;
	Mon, 28 Dec 2026 11:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456150;
	bh=iA9zn0RSGa7g3J9MuL32ZJD/wXRG/ObQF6PcqUqBwZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fgFSG+Ff2R/iuNBKKUnhUaa1aLA4p0ikER4Q34PjxELOV7z8bDWorJ2Qfzz6cQv7s
	 vMwxW9+woy1LL+UZRldo9ELpvmaSf0oeoX0WIO53nnYn9UmLaP/++NhmJ3USjeD28u
	 D5ZB1wrOZqeOdZZ3KYjXgUJILsg5lNjXBT9eAXCF7Morxz2MNfRATAWHQ3Ib2qOMj8
	 UCaxYHYienx8hf5kNIcW5Glu+qZxEx+xbFZOn+tkRCM3y+5Mv5ibR090tFiQhI6w8Z
	 HANBp5o8d/BGGCew0umCAOkaeG/9ttQCfD41jvGbCeMDizNyn8jTuysurAytN3Q8Hn
	 VNPTu792xz8QQ==
Message-ID: <sashiko-outbox-290275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/25] crypto: sa2ul - use software fallbacks for
 empty requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-16-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-16-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:09:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sa2ul: missing Fixes trailer for empty AEAD request fix
--

commit 87c169f371675901a4e23fde48e6fe755d71e5da
Author: Manorit Chawdhry <m-chawdhry@ti.com>

> crypto: sa2ul - use software fallbacks for empty requests
>
> Empty AEAD requests with no associated data or payload reach DMA setup
> with no data to map. This affects encryption of an empty message and
> decryption of a tag-only message.
>
> Route those requests through the existing software fallback. Use the
> same approach for empty skcipher and SHA requests, replacing the special
> zero-length cipher return and precomputed empty-message hash helper.
>
> Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>

[Severity: Low]
This fixes a bug in sa_aead_run() where empty AEAD requests reach DMA
setup with no data to map.  Should this include:

  Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D16
