Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206757;
	b=gkA5YQ8sY8Tlrxgq2bPQXFk89hA3asNkxaRnVvImFprjjOuFFl7NA2gg9DwsNIVs8BAy
	 ZEQ+kuzAuT1RmA3PU83YlsbhJp5294E3yajOKZwmDFdceLMzdvqiiCCiXCst7Q+UGyDC2
	 nzsxZ0+KjVQEnnbRyNFqW2h4y/0CXWdnNnfsziVyM0g8G3SGUvBCmntrMsnxxIktd+M4B
	 x+RU8BdB5M+kJSy1ROyE8052FYrObKOnfG9TQgQLplg9q8f1++Q+UP+EYzRngDrCjj/CP
	 FSqu09YF8OSHMiYgbPADclvvKUI67rJEMM2wSHBy1A/8mpeiQcEvIl1j8gQ0fF4wmLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3CSvLMXnm3H5Oa4P8BO86d7hxWpg2Ao6krTfrEe+eyM=;
	b=rsphLGO7iujAbhj8Z9hewuknevGPgETd5bUejmzs34c6Bhp12hMF/stFjBFCVDjucmbf
	 u2YCslyq/yZVGr887okW+Sn5lGLNOGhk05embGrwha593E+2qXsm1vLnKNcaSLue4xk8f
	 M+lqClKTlLxgN1a2OSYu+VjOEKWUyD+RKY1RL/3X+jPaLAvgJLmFX2Pdy/N2aQ2Rqe78n
	 qPvf7kd6HF5KEiSCr29hTJr9TQNruoXG23isTWGb/iHwzkfZbmhfVoudjdsrw71gNIw1z
	 GqMnZjfKgEdS/b2c8svP9b1Jn+LQDDgecEZdlSG3vDtJa52catbLmLzsEhocUNi5XXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xlgeq2Mg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89CD606A325;
	Wed,  2 Dec 2026 10:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xlgeq2Mg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20961F0092A;
	Wed,  2 Dec 2026 10:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206757;
	bh=3CSvLMXnm3H5Oa4P8BO86d7hxWpg2Ao6krTfrEe+eyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xlgeq2MgvGRK1bODC+uNVJHW58HbGvylIc7JhcwYHxtWQcmZGyqn4lAK1ChBRw2Dq
	 hiOLDEd2PfuwonP0NTEXSxJ/8/Z2zhm5WUZbmRes5jr64enl06xELEqqrZUQR2eHmj
	 YeBBnPdKDsaucVHO9EddnyQzjc97AUSEDQckfy3Afu1Plq/BOpjp1G50FqD8/1+R8e
	 K0OGUwlqPIo4ahOz1cC5pwKxec428p7DKFAgXZwrhEHkh5pR9JeNnwhxh8qJUtoztp
	 Qzhg3p/D1cv8DqUduTxDk3cqNe4CjOeO31tQjCsuYuTDZwZf7MuMfZEH12ILuw3V54
	 dYt+xSQTNbNJg==
Message-ID: <sashiko-outbox-245419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto:
 correct clk and interrupt lines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-2-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-2-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:19:16 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: crypto: interrupts listed before clocks in
  gxl-crypto schema
--

commit 8ce95de18fb36c7a55753dd3491858707fd245b8
Author: Alexey Romanov <romanov.alexey2000@gmail.com>

dt-bindings: crypto: amlogic,gxl-crypto: correct clk and interrupt lines

This commit removes the clock-names property and second interrupt entry
from the Amlogic GXL crypto binding schema and updates the example clock
to CLKID_CLK81.

> diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.=
yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
> index 948e11ebe4eeb..fdc39797a2a9c 100644
> --- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
> +++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
> @@ -20,20 +20,15 @@ properties:
>    interrupts:
>      items:
>        - description: Interrupt for flow 0
> -      - description: Interrupt for flow 1
> =20
>    clocks:
>      maxItems: 1
> =20
> -  clock-names:
> -    const: blkmv
> -
>  required:
>    - compatible
>    - reg
>    - interrupts
>    - clocks
> -  - clock-names
> =20
>  additionalProperties: false
> =20
> @@ -46,7 +41,6 @@ examples:
>      crypto: crypto-engine@c883e000 {
>          compatible =3D "amlogic,gxl-crypto";
>          reg =3D <0xc883e000 0x36>;
> -        interrupts =3D <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>, <GIC_SPI 189 =
IRQ_TYPE_EDGE_RISING>;
> -        clocks =3D <&clkc CLKID_BLKMV>;
> -        clock-names =3D "blkmv";
> +        interrupts =3D <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
> +        clocks =3D <&clkc CLKID_CLK81>;
>      };

[Severity: Low]
Should clocks be listed before interrupts in the properties block, the
required list, and the example node to follow the standard DT binding
property ordering (compatible, reg, clocks, interrupts)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202100714.1154=
60-1-jnieto.alaber@gmail.com?part=3D1
