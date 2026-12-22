Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913279;
	b=yErS7wDT5NX1k3gzyzBCIMDnkdeY6KgEOs7PpvwBorGSPe+5c+uU7Ag3uqvLnsPJ3FpN
	 KY/bx3qMCHiTNEeMchsJMB3Dcrr94pIkJCz/wwOHkkIOErugChpt54ur9qaeNI0aXNkWu
	 Sw3iRIln1bKj9v+fYfEkBJL3na90dyBB9ZXq2BvA7VcSXgRa5khWD30VHO5lJB4sW0AK/
	 YIIg49VX36WcSMWR81Rk44KzHag5LX0mD1E+NsDgepaZNt2PJyLV5hvu1i4vic/cvBQr1
	 YBFW6oqfxM6M0NfA+HVXK+RyKfbnYC+Mp6m5iUa6FaBu9IMLF6+TLssrEq1H9EDvzHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B7xsaYuwYZB/yVogFUWiug3oesm7ReXLOWWqoBkw8CQ=;
	b=tJRAfPtAisVy47z1TpeGtObQc/4KY70uZEw1HCH6dimCtQAVbVnJMVsgxCR6GIqvUm/y
	 JUus8Wwlo3qe+H3Toa/aJew202pDmQtwknvH8fY8EkweOVUfH+Tmz4dGKilTj0E65v0J+
	 kF4pyPX/ORNSVti0aQTU/chjAvrBnOK+xdfleINIT22Mtj816u5jLrD4jH8atRzRKXDrW
	 xEg/998n3kczcKWexlHsVlyxqsbcL93zrSBE1C09wrqXYuiFAJmPMUk9VieCLWVahKoJk
	 112rSln9pl1iEUBN5tBRxXFHYB9qy+D4nGfqOYHmY+07JIks5lCa3i4ZIicXYkW0/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrAJ3VXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC58606A698;
	Tue, 22 Dec 2026 04:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrAJ3VXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F7B1F000D9;
	Tue, 22 Dec 2026 04:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913279;
	bh=B7xsaYuwYZB/yVogFUWiug3oesm7ReXLOWWqoBkw8CQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrAJ3VXaWI95MMmlufFRGXbWVAykSr9W6VNmwxf4WYd1+/RMch9TS5VwSq/QFvIpW
	 tklBu/QjNubJZxZRZAMTbcHLFhmCgjl7cNPVIcmbNamrRt0ZOEozrWQbp4ZAw0HjLq
	 7DcpLA1PbWAv8pWMoSigife28TMy/dr5M2GhaA55yHk68yDKDzIcCdmypw31/vJCkE
	 jbcg022wb2XfZHmg7r8XCTrGJeS2cIlt5lFDHI9/8cVIJKGZyiYhsHw5KRh2ajpALQ
	 iUDg3glBmyKNC+iYqnimXQI0n2ptgVarDqm6mgqY+ViCdqds2//85rrL0xCUKlTjS+
	 R22ZMPz+UfAEA==
Message-ID: <sashiko-outbox-283758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/21] arm64: dts: qcom: Add OnePlus Nord CE 4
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
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, olteanv@gmail.com
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-21-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-21-69333fbc3230@inferno0230.in>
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
Date: Tue, 22 Dec 2026 04:21:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: PM8010 vdd-l5-supply below vreg_l5m_2p8
  output
- [Medium] arm64: dts: qcom: PM7550 vdd-l1-supply max below vreg_l1b max
- [Medium] arm64: dts: qcom: PM8550VS NLDO supplies wired to vph_pwr
--

commit 3d45a0ea26d88a344a4fc11d234399f59895efde
Author: Aditya Choudhury <mail@inferno0230.in>

arm64: dts: qcom: Add OnePlus Nord CE 4

This commit adds the devicetree for the OnePlus Nord CE 4 (CPH2613,
codename benz) smartphone based on the Camano/SM7550 SoC.

> diff --git a/arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts b/arch/arm6=
4/boot/dts/qcom/camano-oneplus-benz.dts
> new file mode 100644
> index 0000000000000..5ba788967bf8a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts
> @@ -0,0 +1,681 @@

[ ... ]

> +&apps_rsc {
> +	regulators-0 {
> +		compatible =3D "qcom,pm7550-rpmh-regulators";
> +		vdd-s1-supply =3D <&vph_pwr>;
> +
> +		vdd-s2-supply =3D <&vph_pwr>;
> +		vdd-s3-supply =3D <&vph_pwr>;
> +		vdd-s4-supply =3D <&vph_pwr>;
> +		vdd-s5-supply =3D <&vph_pwr>;
> +		vdd-s6-supply =3D <&vph_pwr>;
> +		vdd-l1-supply =3D <&vreg_s3b_0p88>;

[ ... ]

> +		vreg_l1b: ldo1 {
> +			regulator-name =3D "vreg_l1b";
> +			regulator-min-microvolt =3D <880000>;
> +			regulator-max-microvolt =3D <1200000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[ ... ]

> +		vreg_s3b_0p88: smps3 {
> +			regulator-name =3D "vreg_s3b_0p88";
> +			regulator-min-microvolt =3D <880000>;
> +			regulator-max-microvolt =3D <1040000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_AUTO>;
> +		};

[Severity: Medium]
Is vdd-l1-supply for PM7550 ldo1 wired to the right parent rail, or is the
vreg_l1b voltage range too high?

PM7550 ldo1 is a linear step-down regulator (pmic5_nldo515), so it cannot
deliver up to 1.20 V from vreg_s3b_0p88, which is capped at 1.04 V.  If
ldo1 is physically supplied by a higher-voltage SMPS, enabling vreg_l1b
will vote on vreg_s3b_0p88 instead of its real parent and risk a brownout.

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
Should the PM8550VS vdd-l1/l2/l3-supply properties point to their upstream
low-voltage SMPS rails instead of vph_pwr?

PM8550VS ldo1, ldo2, and ldo3 are low-voltage NMOS LDOs (pmic5_nldo515).
Pointing them to the fixed always-on 3.7 V vph_pwr rail keeps the
regulator framework from voting on the real upstream SMPS when ufs_mem_hc
enables vreg_l2d, risking UFS VCCQ brownout on unused-regulator cleanup.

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
Can vreg_s1b_1p8 supply PM8010 ldo5 when vreg_l5m_2p8 is configured for
2.70 V to 2.90 V?

vreg_s1b_1p8 is capped at 2.04 V, and PM8010 ldo5 is a linear step-down
regulator (pmic5_pldo502) that cannot boost its input.  Like the other
2.8 V PM8010 LDOs, vdd-l5-supply likely needs a higher-voltage parent such
as vreg_bob1, or enabling vreg_l5m_2p8 will vote on the wrong supply rail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-sm7550-soc=
-id-v1-v4-0-69333fbc3230@inferno0230.in?part=3D21
