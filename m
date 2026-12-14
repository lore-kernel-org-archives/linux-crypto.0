Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247459;
	b=qFeAEoPlgV8Iq0nEjWTFacTUQRPaMkvJGRVJdnmBAIjHCT+0Uee7Te6BLtkRAfE1A45s
	 ljbIOpA6GItwjCnqyI3OvpMANcpjwFRwbI8sHI4Y2jzNS44r0BR0S3a+mBiJigAOPF113
	 /PirIpW22+Y+r+u4gJexBNzwsF1w/4dAMU9znx2sfgGCHIx111Yjtf13sFK+y2RbXdVnO
	 uto1CPvE1AU5ShTW+tH+x4iYJuROCDxMiAY13LSVm+7rUJlX4o0upZniFRAmZ/1KeN51/
	 1jPIkVFAAVuMCB7gqWKu+nb02IqWSDO6exzSRSNC078WIE/qT2NZOO2IYq9pASfcVYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LqvgkdCVkoL4RjaWTbizOmt5d8mC3u/1nknD12cgUwM=;
	b=bYX4aK9NmyZ8TPFTV81qmi4fhNgrGWwA6PysI1HghzljrnM95oz2E3CaYVOvUEqmD7s5
	 2yydsBFCWAxCjxeRzpI0aQzQx8oOJPSGaqLlrIgWcBiKh2vrd7vwnESVpmYpLg0gpX+D5
	 vYLytNOcGxgvElhzPUNqNiJ9w6hE6MNG7QBRaNtiCzOoneNpzImoP9LOkUL5tXjj3BeHu
	 v7ASh+tKAwej2zIlyfCDw/FsRfa/M+YdbwzHm3fBC9G2pEfs1IYjmwtuoQQ2K4PHpNInC
	 XdqtaygUMHS5jLrmbEVat/VBb6SglIL7bAwX5J1jx2UIlmkklDx0KmZCF564rtT8bTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dj1vaMaz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F515606A33C;
	Mon, 14 Dec 2026 11:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dj1vaMaz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576CF1F00936;
	Mon, 14 Dec 2026 11:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247459;
	bh=LqvgkdCVkoL4RjaWTbizOmt5d8mC3u/1nknD12cgUwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dj1vaMaz/fj5QjpSwrUIZD66TmkvW9Y1h4PtUcU76U2roIkM6GQ/9G2e19q3GwL8m
	 IIxrQ9g8fzOjfpb9o1xaS7hfttC4wElU7+mQEAlAjufb2olJTOtsrpRPaxKiacGcBl
	 e1H3xs6AWaTWwuZW//yOK3JjIARIZ0DrJruYYNnptqGjtTznQ1x8XWFS3A2VfFnQD1
	 F5Ua5n07lY8av5qtuy461LmZ9Z2rv1QrJZlCopk126GATqqobW/0rnIFAuOU+wUH+L
	 CWQ9Y4Ye3Lo+pyxRU9MefVq+X12XBd7b4GoF+vBPnP+oISeiGn5fah2ADAsXABoT6O
	 l8KFwwXdWeYmA==
Message-ID: <sashiko-outbox-268429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/22] arm64: dts: qcom: Add OnePlus Nord CE 4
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-22-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-22-05cf157bf454@inferno0230.in>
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
Date: Mon, 14 Dec 2026 11:24:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: PM8010 vdd-l5-supply voltage below
  vreg_l5m_2p8 output
- [Medium] arm64: dts: qcom: PM7550 vdd-l1-supply max voltage below
  vreg_l1b max
- [Medium] arm64: dts: qcom: PM8550VS NLDO supplies wired to vph_pwr
  instead of SMPS
--

commit 98c846f7c958bea9a87f823219ef9130f3132061
Author: Aditya Choudhury <mail@inferno0230.in>

arm64: dts: qcom: Add OnePlus Nord CE 4

This commit adds devicetree support and the Makefile entry for the OnePlus
Nord CE 4 smartphone based on the Qualcomm Camano/SM7550 SoC.

> diff --git a/arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts b/arch/arm6=
4/boot/dts/qcom/camano-oneplus-benz.dts
> new file mode 100644
> index 0000000000000..7cfa9af91edc9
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
Can vreg_l1b regulate up to 1.20V when its parent vdd-l1-supply is
vreg_s3b_0p88 (capped at 1.04V)?

PM7550 ldo1 is a pmic5_nldo515 linear step-down LDO and cannot boost a
0.88V-1.04V input to 1.20V.  If vdd-l1-supply is physically fed by a
higher-voltage SMPS, enabling vreg_l1b will vote on vreg_s3b_0p88 instead
of the real parent rail and risk a brownout; otherwise the 1.20V max is wro=
ng.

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
Should vdd-l1-supply, vdd-l2-supply, and vdd-l3-supply on the PM8550VS
regulators be wired to their upstream SMPS rails rather than vph_pwr?

PM8550VS ldo1-ldo3 are pmic5_nldo515 low-voltage NMOS LDOs.  Wiring their
supplies to the always-on 3.7V vph_pwr rail bypasses enable voting on their
real upstream SMPS rails, risking a UFS VCCQ brownout on ufs_mem_hc
(vreg_l2d) if other consumers drop their votes during runtime PM or suspend.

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
Can vreg_l5m_2p8 output 2.70V-2.90V when vdd-l5-supply is wired to
vreg_s1b_1p8 (1.80V-2.04V)?

PM8010 ldo5 is a pmic5_pldo502 linear step-down LDO and cannot boost a
1.80V-2.04V input to 2.8V.  Enabling vreg_l5m_2p8 will vote on vreg_s1b_1p8
instead of a >=3D3.0V supply such as vreg_bob1 (like ldo3/4/6/7), risking a
rail brownout when vreg_bob1 has no other active consumers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sm7550-soc=
-id-v1-v2-0-05cf157bf454@inferno0230.in?part=3D22
