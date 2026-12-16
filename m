Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415533;
	b=5HMVIdLyd3N6VK0pxbY0XXjrRsD2T4j64so1zevTIJipgjsHpe37g+2WHZFvDcPr+bDf
	 51fc6RMwOjM83cbQiFqmPMQt0IWD+A47NVdBYOu8UayPOuk5R31HGTQHwK6+aG7cCO32E
	 3xY7daL5rMjhDbmrChdCvznPjwRfhvmcrHxrjysO2FVt8K/eTg/4FYBlH35uJfkHmLPD4
	 5CPVfVlqcP6Pt9nvot3S9Bn2TkLzfXcyBwqP4x20WKeexKiFChBG7zb5+7eoTJ5WyxdqP
	 5EAqspAfZJt0EkVWBlPam/huqeWQQj6ZDvJQsXPvFyqv4arkYDOMsn4HJhFZw1sCIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415533;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=416WjVNbRmkV7/Jr4Ib+7ckLi02cV8HBN7cu2ysC2Pw=;
	b=Da8q5niv/2coCz67HY7xQK+VOpilqPvPhvZOkNqnZkCK80k/lV31+iYmpsJ10NlgFPi7
	 dIXAclZr3i9lCuYXDcmAzmFsozUOGGK2ZOennQIX3WzwNmr6LEhSXgfTf7OOahXAVsG8o
	 8nN5jk3zmsRUEgNKS+Z/d2LuSiQvbsbCm7mwIxfG+LHcrQeYqyzK0/s0sVci1xZSahK59
	 5D2ErXCGTULC8S0YEK4PGV4C/qTZQ9Zw9c981eYYU7zvjeX61GXWMZe7+2CCMTmKxcfNm
	 OwzELYhbOCG8it2mtawFJHBefksNOmzM17jeBGQVyFXJkjUe0chUGStGoJM2bIquQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7+YCVgN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54294606A321;
	Wed, 16 Dec 2026 10:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7+YCVgN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09FAE1F00936;
	Wed, 16 Dec 2026 10:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415533;
	bh=416WjVNbRmkV7/Jr4Ib+7ckLi02cV8HBN7cu2ysC2Pw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U7+YCVgN0XvXAixY4+wrHLpBVw5fbhbgHoULr4q5hh8N0DUJh3p37+kSYJ2uQeVzw
	 7wDCbA1FmPCNtxUhTCab1Ab4f8sAIDEa+lY9MqlTmmIVwQmmfwMyWnf5vS6Cxx5tPb
	 jop1atzdxOIn85YeY+I3PcoI0nH5Jm2xjCsOnVUIxB5bMTHKVznBXyzh+z5T/iz1gP
	 Yz4Ie3kDZYWvBO15+MXZKKphNiNBC5wlwBEBjhwc261ph+mvlSNMlntmusdb9dgowF
	 pobvflCUIjBJ04ydkwGmEX/yWfNxqoMdULp9SVc63pHXYBtKON9sbDkZccWcNV5GUE
	 iMBFAHjQ29PtA==
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, 
 dmaengine@vger.kernel.org, linux-mmc@vger.kernel.org
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
Date: Wed, 16 Dec 2026 11:05:29 +0100
Message-Id: <179741552966.18224.1257184164713787364.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 11:06 +0000, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  drivers/soc/qcom/socinfo.c       | 1 +
>  include/linux/soc/qcom/socinfo.h | 1 +
>  2 files changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
