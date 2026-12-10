Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913300;
	b=HZRXA3T4ybaHMpO5IDgLe6U2+pRYGCpCXhATg3BP0uSl8THtk46+Uyh+XA+XL7aGhUyz
	 SryDkZqKebGwBB/qASxxjwSGODQmFTNzhiwbBBhX+Sl1yp3HqjHM52vzdYGZrS7YyqQ81
	 zeLD0gz4+8gPx8OXajY/0s8PrP5Zz7oCcEh+37L9oOQ1OAc2yFBcovg1xpdE8H4MNYFXG
	 yL9bG+dqopQ+FR4KC/+AmlhLZYYoDUt9xhQP6EPuLTxboUFs6soyCxPRiXly8p/6mlMfs
	 8BON/OiosPSbRUA8qOiSvo6szPQ7aC9WC+L+cpslK/9zvIkPWp8tanLI9pSk/xCwmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xztBiodnw1dg+04g9m9md8+YQO8gxKHBk47cuaT2ri0=;
	b=lAkKAFTmHHWONslpqSVUeSPYqJ7Ey4+fC79dII5wJfdgbTi3jhnJQP4lPPZMGELpgE5X
	 esUhQaCmv9mJBr+apmRkE1BkHWiI4+H+d4pC4T24JycMjnVC+t32E86+eJfhPGljHM/29
	 uz0/+5nLxLF+c8oEPlzckEB9xW8tSl2NuJuv0GJOLaP+kmDw+gsfv5hkTwUVQZHftrY/Q
	 PPn2DvF7GTdFKBWeerx4d+HD6MbckvvvBVxAIabEfl7NDbmokWDBmt2q+i1AI2d6OCA8Q
	 SnJqYuQ2qirpN2050900SNQ4gZxMomx5S/iMvcu56bdeWy9DV7K2qf7ERrZiqA6ihEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwIdgmig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CBA606A325;
	Thu, 10 Dec 2026 14:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwIdgmig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9811F0092B;
	Thu, 10 Dec 2026 14:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913299;
	bh=xztBiodnw1dg+04g9m9md8+YQO8gxKHBk47cuaT2ri0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nwIdgmiguZrhT3N1HGBJ6AeVwvxY+Bdx51iFp14G0c3uiCOLrG0BlhtLiyEnMvuVM
	 /dcR+JdAqm/8nMJgHCWjkir07jJR+U9bee6y27oNYRr1LvqrLhpzgumiU/6h582Gg+
	 OLHBGguDwJeIBw8dhn+8z2t0aphZnrPdwoXTeZcysBSX9c5BbLd3FseZHxhmSSwrrm
	 5ZWPijkT+r0NEmvEUOBJdFgcOxXVYp7SbBkEJJvjh/QO+ePk1s2BjAFGue48ChZB5f
	 gHLBdCNmGlmZyG+K5lgu3feP/i5CvBv4V5SEDesLY4wNCtdC1GnJ0Mu0b7UEfxqk7a
	 Fqy7KhHR33VQA==
Message-ID: <sashiko-outbox-261308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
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
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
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
Date: Thu, 10 Dec 2026 14:34:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: invalid chassis-type value headset for
  dt-schema 2024.4
--

commit 0cddea5b699eff3a66231e0c106a96adebac1bcc
Author: Stanislav Aleksandrov <lightofmysoul@gmail.com>

arm64: dts: qcom: Add Samsung Galaxy XR

This commit adds device tree files for the Samsung Galaxy XR headset
(Qualcomm Halliday / SXR2250P), covering rev22 and rev25 boards with
PMIC regulators, keys, USB, and UFS support.

> diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi b/arch=
/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
> new file mode 100644
> index 0000000000000..cc225c78016df
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
> @@ -0,0 +1,214 @@

[ ... ]

> +/ {
> +	chassis-type =3D "headset";

[Severity: Low]
Does chassis-type =3D "headset" fail make dtbs_check with the minimum
supported dt-schema version?

Documentation/devicetree/bindings/Makefile sets DT_SCHEMA_MIN_VERSION
to 2024.4, whose root-node.yaml schema does not include "headset" in
the allowed chassis-type enum.  Omitting chassis-type until dt-schema
supports it would avoid schema validation failures on these DTBs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-halliday-d=
ts-v5-0-43cdd5b695dd@gmail.com?part=3D10
