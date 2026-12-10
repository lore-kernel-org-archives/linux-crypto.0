Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894209;
	b=nNYy1TO8w8Zg+e5GjNfnFSh3cMq7iyjtDQEINVZVHDJPp3ckxiyQV2mnEyICAx4m0/Aa
	 4QkMzVnTFGsuwrq+ScOaYQZot539B0GqrBWhXfHQ8pzNtJcmuprSN++le4q3WGAPI58KG
	 W9Ky7L+TX7tnOaIUag83/6TYIILG4UnDiaFHy+oTHneZnXKdym9Hm9cuoNJx3oLom0JTG
	 pZdLGwrKmomn0LxisWaf8ZIoIecilXxh991Gb9tlWAjgrAZHs7aJJumLQCFul1wWn0Br8
	 97pXsL3au4HOyrMd5q1tQCd71iQL+Vd0hU03tSdvKCJecvCVLXx55wul9gKSBlZQEvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=naTc/R2gsVNElLr/FJO6y0vdhTXz97h8VNJeJXrCm14=;
	b=Xn+sVuyrNqWpypQOV2BdZx4tQsnpLnUnk4xD1yfbrVhN8FnJ8Vc880UtW44O1GBxvPPZ
	 NH55gSWhoiLYCAdlj/eyx9WbD88ETPfgt7IXO1f173hJvSGH6/N9jrbFcbHZ9aNyMT8CJ
	 1fxjnY7stJXshpvhit5Lj79fccXEZVN1jWFWafMPVB+9ESYrHCeAmpdwDsTMjBN81lCjf
	 bUyZccvnOub6AVhU4PbYuJniTba1dOC3n+P54Wn4kSZzv5OZcyDX6Qp0CbOSWHlnQhQe/
	 QDU+pvMTzSrvOYrlL6LvoUxk8vYgfn75YlCbuXIJZWr5O25oQwIGT/cwMXiGxWgJglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc8tvOGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 84E6E606A31A;
	Thu, 10 Dec 2026 09:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc8tvOGc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3F6DC1F0092B;
	Thu, 10 Dec 2026 09:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894209;
	bh=naTc/R2gsVNElLr/FJO6y0vdhTXz97h8VNJeJXrCm14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bc8tvOGckl+Uh8Ola24CuqVf5GRDTccYZl89USFXBLQdIK060DsizYJo6dBeFD7Ad
	 yPn4xIZhAFxApVKdqlXTlPE/YrNTgb++Qodv/wIlsKBBTkQZEOPJqCf4WzTruDPED1
	 04zDVsaI6JYyA7z2Qxme5YsSHbejy47z6/nHqZ0UwMNdsH5ttkQLs45kybKPd5VjbM
	 S/JeDKrKRA74yYAYFo6HP6J3uqUK0TigUwnqs5rIFiw+Vg8srbau48OqXI3vRRJh9d
	 4aWBYe7ubC3828PncAwh1K3VGwIt+PZBiLDJw130YkW75S3ifM7tiOIoPOEJpG7ZJd
	 E2CN9Unslp+bQ==
Date: Thu, 10 Dec 2026 10:16:45 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Stanimir Varbanov <svarbanov@mm-sol.com>, Thara Gopinath <thara.gopinath@linaro.org>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 1/8] crypto: qce: Limit SM8850 revision 2 BAM FIFOs to
 4 KiB
Message-ID: <ysgfzf6ghjik7wexzvvi52fzywlqp3dp24df32fn4xs2cifopy@z765yuipflwg>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-1-0031e63a95bc@oss.qualcomm.com>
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
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-1-0031e63a95bc@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 02:39:29AM +0800, Wenjia Zhang wrote:
> SM8850 revision 2 requires 4 KiB descriptor FIFOs for the QCE BAM pipes.
> Programming the driver's default FIFO size can cause an SMMU fault and
> leave automatic crypto selftests waiting for DMA completion.
> 
> Allow a BAM client to select the descriptor FIFO size before the pipe
> is initialized. Use the configured size for descriptor placement,
> wraparound and consumed-descriptor accounting. Request an intermediate
> interrupt when an explicitly sized ring cannot hold an entire EOT
> transaction, so that the remaining descriptors can be queued.
> 
> Select 4 KiB for QCE on SM8850 revision 2 and retain the existing default
> for other platforms. Reject size changes on an initialized or busy pipe.
> 
> Prepared with assistance from OpenAI Codex.
> 
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
> ---
>  drivers/crypto/qce/dma.c         | 41 +++++++++++++++++++--
>  drivers/dma/qcom/bam_dma.c       | 77 +++++++++++++++++++++++++++++++---------
>  include/linux/dma/qcom_bam_dma.h | 12 +++++++
>  3 files changed, 111 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
> index 0df06e2903f06f8b966fa58befb26efd5bc50a68..7ec08218f6f08e069f737295ed12ca68aef0dbbf 100644
> --- a/drivers/crypto/qce/dma.c
> +++ b/drivers/crypto/qce/dma.c
> @@ -5,10 +5,43 @@
>  
>  #include <linux/device.h>
>  #include <linux/dmaengine.h>
> +#include <linux/dma/qcom_bam_dma.h>
> +#include <linux/sizes.h>
> +#include <linux/sys_soc.h>
>  #include <crypto/scatterwalk.h>
>  
>  #include "dma.h"
>  
> +static const struct soc_device_attribute qce_crypto6_r2_soc[] = {
> +	{ .machine = "SM8850", .revision = "2.*" },
> +	{ }
> +};

The same FIFO size constraint applies to Molokai. We can read the IP
version from the crypto registers, isn't it enough to just apply the
quirk to QCE == 6.0.0? The problem is fixed in v6.0.1.

Bart
