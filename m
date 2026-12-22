Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913563;
	b=hPht+rf1xy1gN7yn64hkWVIDRXm2gTuMhh9Jfg9nbBXLpbtbWi2xJqn6FeXV9vatrb72
	 5E1s/Cfrjpb+ghbnL2tekgtwhtMoXluPuCUC85z7mqy2qdeMDgSD/k4nYr/DKtifeiFLe
	 y98SMxIQJey2PYlBEjdbPG186MKt7OMB68OlCmDRhS7PflvYnOUAHs5RtQ/1JF39Mpd31
	 FiUAF4Ga6qKqE0vO8H+L2+uhwQ98R9x0++o18vIW8YvAxl7l9EzUd5s5SGD92tYyVWdxm
	 KU55zRjVJd+QwT0faaS/NkEa594CwGGaaUlpHR9zfJfgaj54v8ijLhQeeJkPEzHdBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oWgqkhtgmnb72Jpc4j0oMkDmaQ3gscifDgq0Yjs56OE=;
	b=SH7NYkgyB5pkpWohIxVtZ1k2l368pM8UnKDmAKJbfO3pVx1mnIQKIy7nUgm2kE70u99z
	 wBawUDXZ77PqbKKhMX6N97oVVchq48kNpjBOjZ1ZAXD8/xkV1nDPaqntr9CrofDkBhZuJ
	 R4S3uBXZrSOAdZkg6KBhr9M9JklJwGBwrw792XtFf6qmtDGKtxVECM+Qo3oyXSr2/4KwI
	 60UI5bwGrSygiX2hpzxCUgw4DVz6S5KLgEx04yRPyPsB8eEwBNWetlpj0iDIVzX2Ua+kJ
	 zlXTyDemQqLbjIPYMK+YBkxPuSWpeaxRmiAe5TKiwBt8MpPZqoUC5tSFo6w+3YZaqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPSqNKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6D3606A33A;
	Tue, 22 Dec 2026 04:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPSqNKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBCA1F000D9;
	Tue, 22 Dec 2026 04:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913563;
	bh=oWgqkhtgmnb72Jpc4j0oMkDmaQ3gscifDgq0Yjs56OE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UlPSqNKmG78xQb22w9m2FB88V007w3b+c9IsJxFi0LoJbFLPkR+vxNN2SzwWtcU3C
	 bT4xcFGrz5NjkJ9EHuC7tqDT6ASxTuugrjkRsqwfBLb/v92LRhJmYQsbXP8YuL7Wt6
	 HRSw5CDSbegvWKXXPowQ7Ee8ygWmGolN1hNdX1FW8UyP0iaS6l1uJ9ehVgt6kKY8C2
	 m3dz7zKriOsenqrsRV48uZvAjaNXAl8vMrxeU5jben1PD+yyjMhDL6znmm5ykG53pj
	 kbkKQU6rFK88XIrowt/RbbkkS6iug3cLu7JDVbmaGfQpX2BvBLNhsZbJFOlpnPcEkS
	 P3m7NZtGcfTFA==
Message-ID: <sashiko-outbox-283761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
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
Date: Tue, 22 Dec 2026 04:26:01 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] arm64: dts: qcom: camano: missing rpmhpd binding and driver
  support
- [High] arm64: dts: qcom: camano: missing tlmm binding and pinctrl
  driver
- [High] arm64: dts: qcom: camano: remoteproc_cdsp lacks binding and
  driver match
- [Medium] arm64: dts: qcom: camano: apps_smmu missing from SMMU-500
  TLBIVAL errata
- [Low] arm64: dts: qcom: camano: remoteproc PAS nodes violate DT
  bindings
- [Low] arm64: dts: qcom: camano: invalid ufs_mem_hc compatible breaks
  dtbs_check
--

commit fdbc35764986b96e7f4602813454e39c9e8319eb
Author: Aditya Choudhury <mail@inferno0230.in>

arm64: dts: qcom: Add initial Camano dtsi

This commit adds the initial devicetree include file describing the Qualcomm
Camano SoC, including CPUs, caches, interconnects, clocks, power domains,
remoteprocs, and peripheral controllers.

> diff --git a/arch/arm64/boot/dts/qcom/camano.dtsi b/arch/arm64/boot/dts/q=
com/camano.dtsi
> new file mode 100644
> index 0000000000000..18042162edc73
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/camano.dtsi

[ ... ]

> +		ufs_mem_hc: ufshc@1d84000 {
> +			compatible =3D "qcom,camano-ufshc", "qcom,milos-ufshc",
> +				     "qcom,ufshc";
> +			reg =3D <0x0 0x01d84000 0x0 0x3000>;

[Severity: Low]
Does this compatible list pass make dtbs_check?

Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml selects this
node via qcom,milos-ufshc, but does not document qcom,camano-ufshc, does not
allow prepending another compatible ahead of qcom,milos-ufshc, and requires
jedec,ufs-2.0 as a fallback.

[ ... ]

> +		remoteproc_adsp: remoteproc@3000000 {
> +			compatible =3D "qcom,camano-adsp-pas", "qcom,sm8550-adsp-pas";
> +			reg =3D <0x0 0x03000000 0x0 0x10000>;

[ ... ]

> +		remoteproc_mpss: remoteproc@4080000 {
> +			compatible =3D "qcom,camano-mpss-pas", "qcom,milos-mpss-pas";
> +			reg =3D <0x0 0x04080000 0x0 0x10000>;

[ ... ]

> +		remoteproc_wpss: remoteproc@8a00000 {
> +			compatible =3D "qcom,camano-wpss-pas", "qcom,milos-wpss-pas";
> +			reg =3D <0x0 0x08a00000 0x0 0x10000>;

[Severity: Low]
Are the Camano PAS compatibles for remoteproc_adsp, remoteproc_mpss, and
remoteproc_wpss missing from the DT bindings?

Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml omits
qcom,camano-adsp-pas from both compatible and the 6-interrupt allOf branch
for shutdown-ack.  Similarly, qcom,milos-pas.yaml defines compatible as a
single-string enum, rejecting the two-element fallback lists and omitting
qcom,camano-mpss-pas and qcom,camano-wpss-pas, so all three nodes fail
make dtbs_check.

[ ... ]

> +		tlmm: pinctrl@f100000 {
> +			compatible =3D "qcom,camano-tlmm";
> +			reg =3D <0x0 0x0f100000 0x0 0x300000>;

[Severity: High]
Is driver and binding support for qcom,camano-tlmm missing from the tree?

With no driver matching qcom,camano-tlmm and no fallback compatible, tlmm
never binds at runtime, leaving all pinctrl and GPIO consumers such as
uart5, sdhc_2, and ufs_mem_hc in indefinite probe deferral.  The missing
binding also causes make dtbs_check to fail.

[ ... ]

> +		apps_smmu: iommu@15000000 {
> +			compatible =3D "qcom,camano-smmu-500", "qcom,smmu-500",
> +				     "arm,mmu-500";
> +			reg =3D <0x0 0x15000000 0x0 0x100000>;

[Severity: Medium]
Does qcom,camano-smmu-500 need to be added to qcom_smmu_500_tlbival_errata[]
in drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c?

All other SM8550-generation and newer Qualcomm SMMU-500 compatibles are
listed there following commit e1fc47d7e665 ("iommu/arm-smmu: Work around
Qualcomm SMMU-500 TLBIVAL granule issue").  If Camano silicon shares this
erratum, omitting it leaves force_min_tlbival_granule unset in
arm_smmu_tlb_inv_range_s1(), so large IOMMU unmaps such as
dma_free_coherent() will leave stale TLB entries pointing to freed pages
and risk DMA use-after-free.

[ ... ]

> +			rpmhpd: power-controller {
> +				compatible =3D "qcom,camano-rpmhpd";
> +				#power-domain-cells =3D <1>;
> +				operating-points-v2 =3D <&rpmhpd_opp_table>;

[Severity: High]
Is qcom,camano-rpmhpd missing from both the DT binding and rpmhpd driver?

qcom,camano-rpmhpd is absent from
Documentation/devicetree/bindings/power/qcom,rpmpd.yaml and from
rpmhpd_match_table[] in drivers/pmdomain/qcom/rpmhpd.c, with no fallback
compatible.  This breaks make dtbs_check and leaves rpmhpd unbound, which
blocks gcc (via RPMHPD_CX) and cascades indefinite probe deferral across
dependent SoC peripherals.

[ ... ]

> +		remoteproc_cdsp: remoteproc@32300000 {
> +			compatible =3D "qcom,camano-cdsp-pas";
> +			reg =3D <0x0 0x32300000 0x0 0x10000>;

[Severity: High]
Can remoteproc_cdsp bind to any driver with compatible qcom,camano-cdsp-pas?

qcom_pas_of_match[] in drivers/remoteproc/qcom_q6v5_pas.c has no entry for
qcom,camano-cdsp-pas and there is no fallback compatible or DT binding for
it, so CDSP never probes and make dtbs_check fails.  Because this node uses
power-domain-names "cx" and "mxc", which differs from both
milos_cdsp_resource and sm8550_cdsp_resource, it needs its own driver
resource entry and binding documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-sm7550-soc=
-id-v1-v4-0-69333fbc3230@inferno0230.in?part=3D20
