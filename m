Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762372;
	b=N0BFsZx8bBFdDSYqTlgKyVjUJt1ReqshtUWTV1uDBRu+GJycX+8CnHHvvFFBSqY0WI6m
	 GIV5hBQbfiULImA8uqAWEdfGUWxahHUxfgZj1SGtGcRRnQpMgIsRvEwYop7y9jPVaxkSA
	 fhmKoczvDZ+JNj2hx7iAWORSFSDOZNYY2YoSI3jUVkiT183WXby3AeVFsCM+svKsu9m+V
	 i+PqGybXh3KBgzcN+/xcGwPg+EJzf91nFax3a/kFdlia/67HsotLcxDvhxFiIQKc4DBBc
	 uKqpLgZwwLaExzabfT213b5JwUo4VeikYF61e/iWiDSnUnOoj78T+VcvMfcA/eARMaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762372;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XfgN6mc7ilY5bFaswQAj91X2iINvClCNQnGlVAkQ1ss=;
	b=hIOLodAlYS2NCHD1i94arY4j470k+F0bSP0WyXpEwu5SYogUP7oJnYhNMcr7bJMCOp0i
	 Zpkx6zl6PUN6AxllGam8zgST+8MJqGDUgNS6YQxQiguE2C3Lzh1u9Ac7b7/MTp5Lf+L+S
	 ke+DQbF8XXMuy6d2yNsiskGKCHGPhDdG6vxUmdtGxrWnv8sciqR97Zrs06RHX8tQ/EUMU
	 Jbjo4H0svjOITGsJNEJIb18snrWwyirzNeR5No6B9hIw1cZfLQfofYqZFSf169iQgCd0o
	 lbtmU+sa7fRSSgmux7F+MCx9yNgrJjr3Ahh10s42ucKogkOS0PtCqFdoS9LEmwq9raw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmPlrP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305C0606A31A
	for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 10:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmPlrP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1651F000E4
	for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 10:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762371;
	bh=XfgN6mc7ilY5bFaswQAj91X2iINvClCNQnGlVAkQ1ss=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=HBmPlrP2zWYWFYr1VrLFscOuuahGlwYVkBDSfOiQU5RjTMi6gbfqycy0cz/Bh9DAW
	 EbPV8ncVSiJ26v5GRw++wtVe1Y+d0m+g6WaedRu06Mv+aNEuOv7hEnu3mu0x37HQx3
	 kmNwOQXL38YUIS8Sp9Jq5KIxB/eNqvugB7x3y630hpRbTiuXF2T8p2tlA4Dp1LA/OD
	 Xn0uhG1KA2TSdufF37ZcxYn42GkpCLUgpRFlLdAOM39wsEQH/pMnxqzITjxhXCZs8+
	 ybHbM4W5OWnxHMg50kvJiupcQ/0Ycvk4xpVsW+doiLtdY9A34hM72aSChiXUNbbGF4
	 +vdlTgpulys6A==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so27690791fa.2
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 02:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9AGcoiDjfO4QpiD6cYbGrxdr9GBPLBPRB99fiJLrL6t4DoX1WfE0dWrKouMvCVFkWkvUvRsyH+Hp+M6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmetfyFeYbBprPc4rWTYCCtRTNyznTtV6aKRw6bHEMt5gbTpup
	vtRNZm2BiMkWpPNTCLFNlLUGVOTZxYR85zAptWGpqvQ+rFWawfkCqUQiFUlUsU/zkK1b50i2NkO
	U277ixkEPfchP/o9BBA1CZRxl/HQf0BU=
X-Received: by 2002:a2e:bc05:0:b0:3b0:2508:20bc with SMTP id
 38308e7fff4ca-3be7261bea4mr7860751fa.15.1797762370141; Sun, 20 Dec 2026
 02:26:10 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130020253.3574516-1-alastair@d-silva.org> <20261130020253.3574516-4-alastair@d-silva.org>
In-Reply-To: <20261130020253.3574516-4-alastair@d-silva.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:25:56 +0800
X-Gmail-Original-Message-ID: <CAGb2v67kPe2R6vHJ=-308-o9eWrdLbg4B2zdumVTaySs_6wUkw@mail.gmail.com>
X-Gm-Features: Aa3M54pqbsL5SR5vkWs-pDZiaDuaypjonpuHYhwGuKVumUDyaGIo6Saq0M-KKPE
Message-ID: <CAGb2v67kPe2R6vHJ=-308-o9eWrdLbg4B2zdumVTaySs_6wUkw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] arm64: dts: allwinner: sun60i-a733: Add Crypto
 Engine node
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	Olivia Mackall <olivia@selenic.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-crypto@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:03=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:
>
> Add the Crypto Engine v5 node to the Allwinner A733 SoC dtsi.
>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index e062b08006da..bb0556ddee76 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -546,6 +546,18 @@ mmc2: mmc@4022000 {
>                         status =3D "disabled";
>                 };
>
> +               ce: crypto@4603000 {
> +                       compatible =3D "allwinner,sun60i-a733-crypto",
> +                                    "allwinner,sun55i-a523-crypto";
> +                       reg =3D <0x04603000 0x1000>;
> +                       interrupts =3D <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&ccu CLK_BUS_CE>, <&ccu CLK_CE>,
> +                                <&ccu CLK_MBUS_CE>, <&hosc>;
> +                       clock-names =3D "bus", "mod", "ram", "trng";
> +                       resets =3D <&ccu RST_BUS_CE>;
> +                       status =3D "disabled";

The crypto engine is internal without any external connections. There is
no reason to have it disabled by default and then enable it per board.

> +               };
> +
>                 r_ccu: clock-controller@7010000 {
>                         compatible =3D "allwinner,sun60i-a733-r-ccu";
>                         reg =3D <0x07010000 0x250>;
> --
> 2.53.0
>
>
