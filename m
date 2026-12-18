Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599273;
	b=zMwAGRURbwIWqNPp18ZgGrEsoyL+b+mzbkgFaU5z8s8lceWk1XHpbli3oLoUmnTN4ihV
	 ghK13yVWKC85Yx4zgs1E8o0kYN3SMDwGjlucFHzbW36o8dS08SXqpJIQsNeUJ9eH7oAem
	 9Kq7mVqK3zZz0RVyu0sir7fTBYJoeMsQb/SdgUEYk+fQxLNBXKcHSUbB5znmpS3/UiDp0
	 OuHca+Dfwo1xMYRSllRyPolRuTWoUZEojULQ9qjMsCPKNn/aJqwQY1opfanJso2J52ixj
	 60g/2Z483yErFc91yFKv78QhxPuIheW60eBKsN/gXRYeMzSIWxj/UyAgjzMm1Y4ZOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZZNZDgadXawPVSvxh6+8LedJdDexm7CFDr6UUTdf3bs=;
	b=WMxT3kTFw21keZ419WdZN+oxkCbMpZ1aUnC8dOZVJ0+USSbwJZLSc/4eyN0PqgFEtwQQ
	 lZ5lsaANwTJ2HTacns+R1arboUxjbBVLIbPnwK/a9eExznY3qNVczOGtXSFCvJzpzW3jr
	 bjo71FVadVmV96JwFUl6TyvAHi2IvHbYyNbAMSEOIh8EhnGW51h5CqZao59jmmyFv4N1i
	 ChoQwRgJTe1fhV6S84Nq50ITwTcwevM+WHUUvPcRDNWrG8OmfYxBpzW50XDqMnj1sCt3B
	 LsNomY8ofTSuPS5R/OlacECJZCiZJ+xFSVAOj5b/lNfZo0warnrcNtx1fOKJq5I/Oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0M1gz0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E1667606A68E;
	Fri, 18 Dec 2026 13:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0M1gz0Y
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 58D5E1F000DB;
	Fri, 18 Dec 2026 13:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599272;
	bh=ZZNZDgadXawPVSvxh6+8LedJdDexm7CFDr6UUTdf3bs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U0M1gz0Ys+uCPLAKcsLEPPDFsSth3Maa52XLNxfBlsohv+4Bx4H53LBvPVjVu0sIc
	 eUMt2mPyZK+TCDdOwKFURd5mM7DZiEQp5uQzJRqdAW+XZi+7TGTYc5yxuIN4fcS45p
	 w64MNdokXO256LZlx5cFIisWXb5C7dX0Z46cxuuQO+jTfZD3MGy2nALwmlCWse3aH5
	 bndQOo2my9cPsgJBXQsUQlMOOta/ElW61D9dAoP0r1x0Hpr4YKzFqGWsuuSvHkrouz
	 JxYfJj3WLvXaNgWmRCu3XVN6UOWufbXSjTxBNn82V4NakAG5pAGxqau7jyXX4LJAF+
	 gzB/3sPWXmNUg==
Date: Fri, 18 Dec 2026 14:07:48 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v3 11/23] dt-bindings: firmware: qcom,scm: document
 Camano SCM Firmware Interface
Message-ID: <nztgz7fdi7iijzni7w5srqueibcx2nawjuxk2hh5rp4jranvcl@qqoantga63np>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-11-33971f121835@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-11-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:08PM +0000, Aditya Choudhury wrote:
> Document the SCM Firmware Interface on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
