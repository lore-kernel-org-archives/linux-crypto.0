Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597908;
	b=iysDLTgyJNCoKDwLlge20P1735pbAJQXy65BWZ09+2txjUDue3TJhxA4JQT7ald/Oi/o
	 6LVa26a88b5lZGCMFzJgzK6ZCXwGqzRkhEos4DYKph6WPeJhSkj5WOghVAP+K+msexDs2
	 59jvxEa6TLAR9VcVL5whKrnuriGPn7wxcsc2eck6IhM74A/8FixH5WljskRJFoJ07X8z8
	 80UIitXJe5ZB82ktRlOs8ixzEgfKkAV4aNB4gekWEkoAK5cLe7SiKxc//8TzFXK3s1tU7
	 MTGJwGbccK249mrtplggV4J8/W6+vFHQD9rZcVKvyZ8BGyxdMebko2V9Vi9aTUHihMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tE6qQi1qOKozt/8/5R6ifIn99NWrWHsfvytI65TiKCY=;
	b=ik+POUlJaLOhABa7ZPPIF42k9zN4Ly2q395gTJmBNdoAm7kSFH4DpHSkmwkBWJA9+3Ib
	 QcZw7z7BdKE4piyctDXFDfuWolRBjWkOLc0TGRdkAPcsljjjId0p4aN/IKXoZLkiMsd+q
	 SUMBTpl7F/ocWDFk1PYpufhd39QUvr2W+6lcEbPhrgaaHfEW/fim/g5hG9KjbdCv3t6FK
	 ed36GkXwhOaenLqQyyvuPBM6QGyp5unl2bQp0gPKK9gtFrZxmYIe53cO1eZhzA93k9MQ3
	 ZqsmPKJW/0IgH/P5xiRkhmmZZ8KRm+3iCIlfE5FWwaUgX6av0f15CnjolGaOBCg8Qjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAemPaEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067F5606A33E;
	Fri, 18 Dec 2026 12:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAemPaEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C7C1F000D9;
	Fri, 18 Dec 2026 12:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597907;
	bh=tE6qQi1qOKozt/8/5R6ifIn99NWrWHsfvytI65TiKCY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gAemPaEwJDA/RzFiMY0b/W1wuIy/iyhltGAwqt5Bhf9f6Uhm9SY62F7Go1UkIrcIr
	 xOEjnnW+wuBJBOH9/iqXqmmyhfM20TjzGg4vpuC0nx3USW2rSMUjcYBcKz0Z+fjCTP
	 ozKG5P2ezXED57DJAVMOlx7SN8lZmg1/sGW7f2mCtZyTQXxmvwuBA8ML4ZH5nGTUb5
	 2r/J3W3zqlMQ+9tq0zI+Owh9XjzXPMSUrae+j2rjVo681cJpLmWd8HKeoz3scTKViW
	 abv8sX8IXW1/sv/KuBIEI77NjKbFlYzx93BEXSd4A/iPcJwy/zJfwZot4n3x31LQ4P
	 7iylFWwRpzvRg==
Message-ID: <sashiko-outbox-277651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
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
Date: Fri, 18 Dec 2026 12:45:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] arm64: dts: qcom: camano: missing rpmhpd binding and driver
  support
- [High] arm64: dts: qcom: camano: missing tlmm binding and pinctrl
  driver
- [High] arm64: dts: qcom: camano: remoteproc_cdsp lacks driver match
  and binding
- [Medium] arm64: dts: qcom: camano: remoteproc PAS nodes violate DT
  bindings
- [Medium] arm64: dts: qcom: camano: tsens uplow IRQs bypass PDC wakeup
  controller
- [Low] arm64: dts: qcom: camano: invalid ufs_mem_hc compatible breaks
  dtbs_check
--

commit 9c26a6266159b4d05133fddca3479d00f7f5e0f2
Author: Aditya Choudhury <mail@inferno0230.in>

arm64: dts: qcom: Add initial Camano dtsi

This commit adds the initial devicetree description for the Qualcomm
Camano SoC in arch/arm64/boot/dts/qcom/camano.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/camano.dtsi b/arch/arm64/boot/dts/q=
com/camano.dtsi
> new file mode 100644
> index 0000000000000..5e5810d0b3fcf
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/camano.dtsi

[ ... ]

> +		ufs_mem_hc: ufshc@1d84000 {
> +			compatible =3D "qcom,camano-ufshc", "qcom,milos-ufshc",
> +				     "qcom,ufshc";

[Severity: Low]
Will ufs_mem_hc fail dtbs_check with this compatible list?

Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml selects the
node via qcom,milos-ufshc, but does not document qcom,camano-ufshc, does
not allow prepending a SoC compatible before qcom,milos-ufshc, and
requires jedec,ufs-2.0 as the final fallback.

[ ... ]

> +		remoteproc_adsp: remoteproc@3000000 {
> +			compatible =3D "qcom,camano-adsp-pas", "qcom,sm8550-adsp-pas";

[ ... ]

> +		remoteproc_mpss: remoteproc@4080000 {
> +			compatible =3D "qcom,camano-mpss-pas", "qcom,milos-mpss-pas";

[ ... ]

> +		remoteproc_wpss: remoteproc@8a00000 {
> +			compatible =3D "qcom,camano-wpss-pas", "qcom,milos-wpss-pas";

[Severity: Medium]
Do these three remoteproc PAS nodes violate the DT bindings and fail
dtbs_check?

qcom,camano-adsp-pas is not listed in
Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml (either
in the compatible list or in the 6-interrupt rule for shutdown-ack).

Similarly,
Documentation/devicetree/bindings/remoteproc/qcom,milos-pas.yaml defines
compatible as a single-string enum without qcom,camano-mpss-pas or
qcom,camano-wpss-pas, so it rejects both two-element fallback lists.

[ ... ]

> +		pdc: interrupt-controller@b220000 {
> +			compatible =3D "qcom,camano-pdc", "qcom,pdc";
> +			reg =3D <0 0x0b220000 0 0x10000>, <0 0x174000f0 0 0x64>;
> +			#interrupt-cells =3D <2>;
> +			interrupt-parent =3D <&intc>;
> +			interrupt-controller;
> +			qcom,pdc-ranges =3D <0 480 94>,
> +					  <94 609 31>,
> +					  <125 63 1>,
> +					  <126 716 12>,
> +					  <138 470 5>;
> +		};
> +
> +		tsens0: thermal-sensor@c271000 {
> +			compatible =3D "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg =3D <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts =3D <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;
> +			interrupt-names =3D "uplow", "critical";
> +			#thermal-sensor-cells =3D <1>;
> +			#qcom,sensors =3D <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible =3D "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg =3D <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;
> +			interrupts =3D <GIC_SPI 507 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 641 IRQ_TYPE_LEVEL_HIGH 0>;
> +			interrupt-names =3D "uplow", "critical";
> +			#thermal-sensor-cells =3D <1>;
> +			#qcom,sensors =3D <11>;
> +		};

[Severity: Medium]
Should the tsens0 and tsens1 uplow interrupts route through &pdc via
interrupts-extended instead of going directly to &intc?

GIC SPIs 506 and 507 fall inside the first qcom,pdc-ranges entry
<0 480 94> (PDC pins 26 and 27).  pdc_setup_pin_mapping() disables every
mapped PDC pin at probe, so bypassing &pdc means enable_irq_wake() in
tsens_suspend_common() never arms those PDC pins, breaking thermal
threshold wakeup from suspend and APSS power collapse.

[ ... ]

> +		tlmm: pinctrl@f100000 {
> +			compatible =3D "qcom,camano-tlmm";
> +			reg =3D <0 0x0f100000 0 0x300000>;

[Severity: High]
Is there a binding and pinctrl driver for qcom,camano-tlmm?

No binding documents qcom,camano-tlmm and no driver in
drivers/pinctrl/qcom/ matches it.  With no fallback compatible, this
breaks dtbs_check and leaves tlmm unbound at runtime, causing consumers
like the uart5 console and QUPv3 engines to defer probe indefinitely.

[ ... ]

> +			rpmhpd: power-controller {
> +				compatible =3D "qcom,camano-rpmhpd";
> +				#power-domain-cells =3D <1>;
> +				operating-points-v2 =3D <&rpmhpd_opp_table>;

[Severity: High]
Is qcom,camano-rpmhpd missing both its DT binding and rpmhpd driver
support?

qcom,camano-rpmhpd is absent from
Documentation/devicetree/bindings/power/qcom,rpmpd.yaml and from
rpmhpd_match_table in drivers/pmdomain/qcom/rpmhpd.c, with no fallback
compatible.

This fails dtbs_check and leaves rpmhpd unbound at runtime, blocking gcc
(which depends on &rpmhpd RPMHPD_CX) and cascading indefinite probe
deferral across downstream SoC peripherals.

[ ... ]

> +		remoteproc_cdsp: remoteproc@32300000 {
> +			compatible =3D "qcom,camano-cdsp-pas";
> +			reg =3D <0x0 0x32300000 0x0 0x10000>;

[Severity: High]
Can remoteproc_cdsp bind to a driver or pass dtbs_check with only
compatible =3D "qcom,camano-cdsp-pas"?

No binding under Documentation/devicetree/bindings/remoteproc/ documents
qcom,camano-cdsp-pas, and qcom_pas_of_match[] in
drivers/remoteproc/qcom_q6v5_pas.c has no entry for it.

Because this node has no fallback compatible and uses cx and mxc power
domains (unlike milos_cdsp_resource, which expects cx and mx), CDSP fails
dtbs_check and never probes at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-sm7550-soc=
-id-v1-v3-0-33971f121835@inferno0230.in?part=3D22
