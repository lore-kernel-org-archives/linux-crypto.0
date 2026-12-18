Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598070;
	b=CR0eP89ULPF6zhZmd/AKIiB1JXsTvTTIjb9ViDfBpgtpsnGZXVwyW+S6+FZ6ilWwpfwu
	 s94QyxB6vbIdv2x/g7PuWLrUglZWiJzekfuX6JAZOMLzKYcwTr9TLlXh5N1XnjtRBXQu9
	 plxX3WOb6fxAZRne/kwNxtXBFGQlv30VICPEvPf9UdWb6TIxQeCR7+iqcITdOd7MzlUqP
	 pzZuGeJpwj4i5zRr0Mk/XeBNDsfv3fbyGrSOBEqJiKI+4O6K4cb7gap9jQ8ELivM4sztG
	 7zrDGP6HRzzmP95gSJZw2EUdTOECi5WrGk1Otugwodn5HuN3QFQR3D7IoQ1dYR3lwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qCftkFlYCK09D84ewOKWa/8sl0l4ECW+ZPUBR2QEW9s=;
	b=xnG69QW/jEj9kSLSRocUjV3Q/H0HjI+8j/SnPhC02N0PyC+uuwVmh4/iXtXbO2IHP/hn
	 La20pkEG7uGDg3sQU7Qd5v/5BKz/0km7ZcEiWefgL+Z2oiI7fXhmIV/iyvaLonwVfyroy
	 DjKSZ4yopkNb7XRNlqGuGgPBusTdhYXKvvECFqGxQQxL+i7u8Y4sjtrvcZB+rvPoFMlcC
	 Z+SG/Nr53CyGs4EvrrA4zH49sWLho2M6MZ0qT8crc7DBeoeQzBTpvOa5Ui/mQlOvr8a4p
	 fhBwZ9oVJfHeypoR88o/vBTt6+X3TZjqjfMzvaMOoei4ac4ln7KRj/YUsOUrTa9Slpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l28t5oaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5028606A6A2;
	Fri, 18 Dec 2026 12:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l28t5oaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0AB61F000D9;
	Fri, 18 Dec 2026 12:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598070;
	bh=qCftkFlYCK09D84ewOKWa/8sl0l4ECW+ZPUBR2QEW9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l28t5oaLmG9CosSUrihqy5f2H1KkMibYhnFzcODOlzG8uaGAIzVKjeh5Dre1Y0sc8
	 wDBfQZazs81kfTnjLqRJxDKbMfrMGQuZQCO2nhxFyGo6pDBxPjzMbFVIukB8PFQ0Gm
	 NHVjlo47yxv9aNt97d2Bu5rOw5XlRgvVfoHMCZxP6PqKcFgY6Epg9vqhkOkEe8YvSg
	 IYVftm/2UZ4kpv83cr3y/HiZmKUuOSeEq57gQbMST+fd1iAyvmUYC344NkRlMj/epW
	 zYsLQuANo9IsJ7P3DxL+LSMhjlYjx/hX9TTEzsOCmgoLCjZcAC6K9lamJue2IyFnFH
	 NqnT6BWrtUfQQ==
Message-ID: <sashiko-outbox-277665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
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
Date: Fri, 18 Dec 2026 12:47:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: PM8010 vdd-l5-supply below vreg_l5m_2p8
  output
- [Medium] arm64: dts: qcom: PM7550 vdd-l1-supply max below vreg_l1b max
- [Medium] arm64: dts: qcom: PM8550VS NLDO supplies wired to vph_pwr
--

commit 4ecd9f9cead312049d63f87e5a95a0945314466f
Author: Aditya Choudhury <mail@inferno0230.in>

arm64: dts: qcom: Add OnePlus Nord CE 4

This commit adds initial devicetree support for the OnePlus Nord CE 4
smartphone based on the Qualcomm Camano (SM7550) SoC.

> diff --git a/arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts b/arch/arm6=
4/boot/dts/qcom/camano-oneplus-benz.dts
> new file mode 100644
> index 0000000000000..5ba788967bf8a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts

[ ... ]

> +&apps_rsc {
> +	regulators-0 {
> +		compatible =3D "qcom,pm7550-rpmh-regulators";

[ ... ]

> +		vdd-l1-supply =3D <&vreg_s3b_0p88>;

[ ... ]

> +		vreg_l1b: ldo1 {
> +			regulator-name =3D "vreg_l1b";
> +			regulator-min-microvolt =3D <880000>;
> +			regulator-max-microvolt =3D <1200000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Medium]
Should vdd-l1-supply point to a higher-voltage rail, or is vreg_l1b's
1.20V upper bound too high?

vreg_s3b_0p88 is capped at 1.04V, and PM7550 ldo1 is a pmic5_nldo515
linear step-down regulator that cannot output 1.20V from it.  If ldo1 is
physically fed by vreg_s2b_1p25 or vreg_s1b_1p8, enabling vreg_l1b will
vote on the wrong parent rail and risk brownout.

[ ... ]

> +	regulators-1 {
> +		compatible =3D "qcom,pm8550vs-rpmh-regulators";
> +		vdd-s1-supply =3D <&vph_pwr>;
> +
> +		vdd-s3-supply =3D <&vph_pwr>;
> +		vdd-s4-supply =3D <&vph_pwr>;
> +		vdd-s6-supply =3D <&vph_pwr>;
> +		vdd-l1-supply =3D <&vph_pwr>;
> +		qcom,pmic-id =3D "c";

[ ... ]

> +	regulators-2 {
> +		compatible =3D "qcom,pm8550vs-rpmh-regulators";
> +		vdd-s1-supply =3D <&vph_pwr>;
> +
> +		vdd-s3-supply =3D <&vph_pwr>;
> +		vdd-s6-supply =3D <&vph_pwr>;
> +		vdd-l1-supply =3D <&vph_pwr>;
> +		vdd-l2-supply =3D <&vph_pwr>;
> +		vdd-l3-supply =3D <&vph_pwr>;
> +		qcom,pmic-id =3D "d";

[Severity: Medium]
Are PM8550VS ldo1, ldo2, and ldo3 really supplied directly by vph_pwr
rather than low-voltage SMPS rails?

PM8550VS ldo1-ldo3 are low-voltage pmic5_nldo515 NMOS LDOs, supplied by
SMPS rails on other PM8550VS boards.  Because ufs_mem_hc actively uses
vreg_l2d as vccq-supply, pointing vdd-l2-supply to always-on vph_pwr
skips enable votes on the real upstream SMPS and risks UFS VCCQ brownout.

[ ... ]

> +	regulators-4 {
> +		compatible =3D "qcom,pm8010-rpmh-regulators";
> +		vdd-l1-l2-supply =3D <&vreg_s1b_1p8>;
> +
> +		vdd-l3-l4-supply =3D <&vreg_bob1>;
> +		vdd-l5-supply =3D <&vreg_s1b_1p8>;
> +		vdd-l6-supply =3D <&vreg_bob1>;
> +		vdd-l7-supply =3D <&vreg_bob1>;
> +		qcom,pmic-id =3D "m";

[ ... ]

> +		vreg_l5m_2p8: ldo5 {
> +			regulator-name =3D "vreg_l5m_2p8";
> +			regulator-min-microvolt =3D <2700000>;
> +			regulator-max-microvolt =3D <2900000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Medium]
Should vdd-l5-supply reference a higher rail such as vreg_bob1, or does
vreg_l5m_2p8 have an incorrect voltage range?

vreg_s1b_1p8 is capped at 2.04V, while vreg_l5m_2p8 requests 2.70V-2.90V.
PM8010 ldo5 is a pmic5_pldo502 linear step-down regulator that cannot
boost a 1.80V-2.04V input, and voting on the wrong parent risks brownout
if the real parent rail has no other active consumers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-sm7550-soc=
-id-v1-v3-0-33971f121835@inferno0230.in?part=3D23
