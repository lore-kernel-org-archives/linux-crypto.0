Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016305;
	b=I4+fvKBfx5Smd3/McnW4+fPdKFxKXboGPYXi2Ssf4tYXXGulJuqazeQC7a6baxdIeYZL
	 gnpUO64emtRgglJDStAlLjy6KVm7CVwLNhytUZ52QkuCaBImzKuqRWwoPKszBJGxuLkwE
	 /KMjE/d+O7Ai7kBSddJ5xNBmgnpFSfgYUj6l70DH5Vq4lSPm27Vp62KIZkG3wpH7ZL3Mx
	 aAR52VbD8rOyaojCZwmuRVkzyuGgK8CdBa6sJvfOxRksODAHEWZ1MIdteOTwUdjaiXvXo
	 DkRglUYqUfIaFXod7gjPZSeIfCpflfLeOtNhbmXwROBnL02DfGWQbS351fyQ74191Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=we/oSxWZonenWi152zvHKcR8iDmDhUIJVCK+7xdcH34=;
	b=PCXg01FJX/PFR7oCZeK2030cH8JlH5ldwi7z24aUGE7v+0o8zb9yoAH05FiagVoOYQFM
	 SEqylJSsvETli3XjOygq0SOb6uB4NWlznwnamPo2xKDKvazyLu7SKBocW6DIXvoAKZXEK
	 cIs+ifUoXXfX+95Rh+NSX+O8P3ua7E1EqbfKr28pPP2Q2FbDOsGJbm7kkyleYT3X/M3vN
	 oI/0/De66Mo6aRKBjfcNmXk315c9afhW22HMuZWQK/WMg6N6omiqmzjl/95P8uXw9MUSH
	 0uMtvQjg9Ec490Vukl0P2GrI1FnUtJrJlM7FK5p79hZ2Zy0EHMtI05EXR8xfGjSrSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhHHVSs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0127B606A32D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhHHVSs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94AD1F01562;
	Fri, 11 Dec 2026 19:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016304;
	bh=we/oSxWZonenWi152zvHKcR8iDmDhUIJVCK+7xdcH34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jhHHVSs3+uULgdhROLO0f27/Pj7hGpufe8Ixh//L6uHKybfyfwcTKYL+xeiW+YUKo
	 LFhrd/XGXNwcoe+Vg63Gp/FXeGWQ5esZhGSHqJ/IA1Jzz7ZQm0091ObwAWm0pddqxB
	 kI8PBt4SnMo/NAwhLFxufG2h/pC+ZaQqg6gvojONL0ukFUv9yG3CeftAqKeOV0qLTg
	 1OFg8JtCvn0D7ooL6M3BL9Z8jfKoiBQudoUe+1wbF20lSiZV5uh46bnuSSGgIx7Oz9
	 Zum5kgcIKAKkTkxrudCoBa08Tr5Y5MewHGorw1F1+YZwmNKyiw1DDvctM75bzyDKxB
	 HdquTU5J21T0g==
Message-ID: <sashiko-outbox-264377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 3/4] handshake: pass the traffic secrets in
 the DONE command
Reply-To: sashiko-reviews@lists.linux.dev
To: "Martin Belanger" <martin.nvme.dev@gmail.com>, "Sabrina Dubroca" <sd@queasysnail.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>
Cc: "Willem de Bruijn" <willemb@google.com>, "Donald Hunter" <donald.hunter@gmail.com>,
 =?utf-8?b?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, "Hannes
 Reinecke" <hare@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoIELDtmhtd2FsZGVy?= <christoph.boehmwalder@linbit.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Alistair
 Francis" <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org, drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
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
Date: Fri, 11 Dec 2026 19:11:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] handshake: unexplained uAPI attribute ID gap at value 4 before
  TX_SECRET
--

commit 7427336b516e3a53f34504d0905afd79bfb04171
Author: Martin Belanger <martin.belanger@dell.com>

handshake: pass the traffic secrets in the DONE command

This commit adds tx-secret and rx-secret netlink attributes to the
handshake DONE command so the handshake agent can pass TLS 1.3 application
traffic secrets to the kernel.

> diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/n=
etlink/specs/handshake.yaml
> index 0498ada2dd97a..35953d0af7c76 100644
> --- a/Documentation/netlink/specs/handshake.yaml
> +++ b/Documentation/netlink/specs/handshake.yaml
> @@ -96,6 +96,17 @@ attribute-sets:
>          name: remote-auth
>          type: s32
>          multi-attr: true
> +      -
> +        name: tx-secret
> +        type: binary
> +        value: 5
> +        checks:
> +          max-len: 48
> +      -
> +        name: rx-secret
> +        type: binary
> +        checks:
> +          max-len: 48

[Severity: Low]
Is attribute ID 4 intentionally skipped before tx-secret?

remote-auth is ID 3, so setting value: 5 leaves an unexplained gap at ID 4
and an unused slot in handshake_done_nl_policy.  Since netlink attribute
IDs become permanent uAPI once released, value: 5 should be dropped unless
ID 4 is reserved for a documented reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-keyupdate-=
handshake-rfc-v1-0-42c927f5b26c@gmail.com?part=3D3
