Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247188;
	b=hZV2bI5IA6DQRE769iT7eQvVN8BCQRcMXu0dy7PT378zRHxh+6vxQu8CoHRHPzW9ui9g
	 NQ04sodemcEnt+nViQwFgGbmGX6W0TGIxiKr++XKDa9WFiWJlB/8OrGgU6apMjRHRxgOI
	 rOcqmSAf94fWP+zVsQOIXc5XJ+R0B68Y7CIlS+Ypnyd89/aI9NzVi3VJBWiaKD4oqL96R
	 MVRk8hte4YqsvVtpXpdHLg3TwUzedJxbnywesEB5kuZWONP9xWR0VEwHBDQYtKHvKxwim
	 cvGLsLJW5aqHIUYxA5GAWVONfJEeLTGT8IhYorsqBTDaLZ2NGXy6mKT9ULtpB9Bf/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sriuNvNA92wF7JnRaOs1J/PgMRMilIdXnLvJ7Bi/2F0=;
	b=nWbzj+DP4/ajPHappCkKMWQe3plFHbNkNiCoJliv+61OMqIHoqcMh86i/fHjfPXby7aK
	 yjftWT/715NxOkaxDhU+y1xb8tU9BZlzla21CvxjF0fU0xwnVdl0pPXNp8WHfI0A3ubkL
	 eoC2x1c6y3bWrHtvxKST5dSYRj4HRE9dbinNopLrOqYHQ6uStRDFFJeQjX+JZKydkRqnv
	 VzIf2QE5viVTMuzgXgr6aZLIhhbGdjf7d1jA/fr58JcULrlbxEVZ3doU2TBJndZ9h3Hie
	 m4OM0C3HElN1UCkpHqWAx5Z/MC/EZ7XJnyib+taALvcXkDmCM+4wLpLL5l/jIxKaOOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBSAbA5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8B1606A33B;
	Mon, 14 Dec 2026 11:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBSAbA5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DEC1F01564;
	Mon, 14 Dec 2026 11:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247188;
	bh=sriuNvNA92wF7JnRaOs1J/PgMRMilIdXnLvJ7Bi/2F0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBSAbA5BZBnXgc/vR7sul2/dlg807YgVkUfqPILlu9VAv9sQX67YABYOwCyRfV8Fj
	 ffTqIkm+XLrtuCZCNZIgGLne0jKUws+UTVisAliQVr4HWevqKCtFYi9v5SPcUbqwkk
	 LgirPJHnoNiN3p6LLo9ydTS4uT6mqCsNKOBjJKYlKqlD3qs+8Ji6qdEDqJN/JJt6GY
	 K2VHpm7WyS/n0cthIXAhfKTaclKqXTmHTjVxYdE05F7oSXZvHsXRkkfkjQYeUxQH9O
	 lfTGYhG1ZVtXWgRtcG1ZqHSsgIm8GkLmcQxnmqeS3Rn6eN/ptow9y31nHDZ5RspqtU
	 31Fing34ZcRHg==
Message-ID: <sashiko-outbox-268424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/22] dt-bindings: firmware: qcom,scm: document
 Camano SCM Firmware Interface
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-10-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-10-05cf157bf454@inferno0230.in>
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
Date: Mon, 14 Dec 2026 11:19:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: qcom,scm: qcom,scm-camano omitted from interrupts
  allowlist
--

commit 16b14170de6e14fb9cf812aa7909421b3ff13679
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: firmware: qcom,scm: document Camano SCM Firmware Interface

This commit adds the qcom,scm-camano compatible string to the Qualcomm SCM
firmware binding schema.

> diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/D=
ocumentation/devicetree/bindings/firmware/qcom,scm.yaml
> index fb3da66443ed7..7bd1dc1b11a1f 100644
> --- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
> +++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
> @@ -23,6 +23,7 @@ properties:
>        - enum:
>            - qcom,scm-apq8064
>            - qcom,scm-apq8084
> +          - qcom,scm-camano
>            - qcom,scm-eliza
>            - qcom,scm-glymur
>            - qcom,scm-halliday

[Severity: Low]
Should qcom,scm-camano also be added to the interrupts allowlist in allOf?

The inverted allOf rule sets interrupts: false for every compatible omitted
from that enum, so dtbs_check will reject a Camano SCM node that specifies
the optional wait-queue interrupt.

Every other SM8450+ mobile SoC in this schema (such as qcom,scm-sm8550 and
qcom,scm-milos) is in the allowlist, and qcom_scm_probe() falls back to
platform_get_irq_optional() when wait-queue IRQ discovery fails.  Because
Camano is SM7550, omitting it leaves the schema inconsistent with siblings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sm7550-soc=
-id-v1-v2-0-05cf157bf454@inferno0230.in?part=3D10
