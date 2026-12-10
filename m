Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913480;
	b=rVo8QihqpY68dBHee5WAaMBE5LNlUQ+8BZW1d4WGk8BxlydshSHHm0fDoJilH8Hq6/1C
	 etXbAcD76qPKdU/yUTeAm3Xy+ribqMmZkaLJnr8+3JIcfYyNuEebTmw8SCsG5ZngolZ7R
	 6gOQZZKx8MBsK+wj6Yqv4dwJ2i0tVlRzx8XDT185WqSKKWGKaX5JC3AOg8bes83lVLzFx
	 AkfhW4HBlrJ48J1sRCZab/KsPEBhusKGDu2sF31MvlQr5KPwfH7K7nKGDdpew+JAtVSdi
	 auM8vlXHvF6Q1HokscMqk5qaUr0q+V/Ax7K1czmOg31GZX51bYxWASwRVqO63lbdJtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zdUmCarRtmdW8AHJCPDKEPLK6yS00AZD6krYyH5G1qA=;
	b=qCi31icc2AtYm56hI5K7nxMnimf9+6q5o/Sykz0tLx4Z7UxkttP2mi/9eV0qaNVl/xJl
	 fRM3ZDceSzPRNQ6YZR6l/NPXPvmORdL87s+EubqhvM0JsI4cEsZA6ng5Xc193MrDXKBVd
	 SFdNa0mhBXESn3dMIXpwtLbB1/Bs8TxHNFgoF5y8vvWQ7FHYkIBhdr1owYXo+H7+TnJPE
	 2tKApV4g8t83NKtPZRSaaF+TmnBXN7HNRvlErI0idS94qXUQr6LJMZlnCyGopzQo9p6sW
	 6r971i8aNUAoozQURMdFZNWhdzeNiR3mDKwRz/bWEEwd5xpoAbWRwSTDWmOpatcv2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pyntfvhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462A5606A31A;
	Thu, 10 Dec 2026 14:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pyntfvhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167BF1F00936;
	Thu, 10 Dec 2026 14:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913480;
	bh=zdUmCarRtmdW8AHJCPDKEPLK6yS00AZD6krYyH5G1qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pyntfvhe+UepHcQ2gNJATTC4VSAiAUQpviJ2o4dTVi358COIiGisGi9z7MsoNYl6S
	 GAJmICzigLlA2Ikker/oW9LgAiPPBl6Z7K1e06Y9hS9ADgVJvhlunqfkyWcjjyRUOR
	 LokOTfnErJJiYqhD3ba9AOvqBB4pnPSNfjUVrT9Ul5poOB4MdKf4ch5rD9UBuBzQ9y
	 eL00TUtolm1hvW8u8h2xKby/mQmxYIbVSlpoIC1JYdAXyfciLAcuqw2JahRasrXTJM
	 7SATbjU5/uTsrKyuDwqg9i1NigIDgu8ufkd5AWYJBnAJqunlIKJOkGyccUJG/6JGTx
	 pzxDh8miUvqhg==
Message-ID: <sashiko-outbox-261318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stanislav Aleksandrov" <lightofmysoul@gmail.com>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Radu
 Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <wesley.cheng@oss.qualcomm.com>, "Vinod Koul" <vkoul@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Manivannan Sadhasivam" <mani@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, olteanv@gmail.com
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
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
Date: Thu, 10 Dec 2026 14:37:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: halliday: undocumented qcom,halliday-tsens
  compatible
--

commit 2450a848e6ec954fb314bd65827d7490d9e95871
Author: Stanislav Aleksandrov <lightofmysoul@gmail.com>

arm64: dts: qcom: Add initial Halliday dtsi

This commit adds the initial base devicetree (halliday.dtsi) for the Qualco=
mm
Halliday SoC (SXR2250P / Snapdragon XR2+ Gen 2), describing CPUs, GIC, PDC,
timers, SCM, SMEM, RPMh, TLMM, GCC, SPMI, SMMU, USB, UFS, TSENS, and thermal
zones.

> diff --git a/arch/arm64/boot/dts/qcom/halliday.dtsi b/arch/arm64/boot/dts=
/qcom/halliday.dtsi
> new file mode 100644
> index 0000000000000..a3207c0c8d4b2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/halliday.dtsi

[ ... ]

> +		tsens0: thermal-sensor@c263000 {
> +			compatible =3D "qcom,halliday-tsens", "qcom,tsens-v2";
> +			reg =3D <0x0 0x0c263000 0x0 0x1000>,
> +			      <0x0 0x0c222000 0x0 0x1000>;
> +			interrupts =3D <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 508 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "uplow",
> +					  "critical";
> +			#thermal-sensor-cells =3D <1>;
> +			#qcom,sensors =3D <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c265000 {
> +			compatible =3D "qcom,halliday-tsens", "qcom,tsens-v2";
> +			reg =3D <0x0 0x0c265000 0x0 0x1000>,
> +			      <0x0 0x0c223000 0x0 0x1000>;
> +			interrupts =3D <GIC_SPI 507 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 509 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "uplow",
> +					  "critical";
> +			#thermal-sensor-cells =3D <1>;
> +			#qcom,sensors =3D <15>;
> +		};

[Severity: Low]
Is "qcom,halliday-tsens" missing from
Documentation/devicetree/bindings/thermal/qcom-tsens.yaml?

The v2 TSENS compatible enum in qcom-tsens.yaml does not list
qcom,halliday-tsens, so make dtbs_check fails schema validation for both
tsens0 and tsens1.  A binding update adding qcom,halliday-tsens to
qcom-tsens.yaml would resolve this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-halliday-d=
ts-v5-0-43cdd5b695dd@gmail.com?part=3D9
