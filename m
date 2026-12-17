Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509377;
	b=foyVHA1/zi9qiOY8xpQnB1ztUur6ZMAVILUbkkEYtyemnVshrbIVHGgiAcy3yPEDPbX6
	 k6OzuGssD8z7/WJiSc2XedPu0QH6UWyV6+4zskwT3I2wvOb9lne9twn9ydclPa8iO/w9I
	 emHkPVnOWg8Tdk3+uouDCsAyPUboJ+W3MEnKxiwdS8sGaotlklanP8p3AhhKrHE+8VqyK
	 H6+V6lUH/ZgdT+TrrbozYw4dT22Gp/zNAJbJbfjE0Phi+P6BPSIINjXBvyRdlsJaY5VjB
	 3RvA8bXi0bSM5HHNd/FqQjylBviP2kwuSdq5qfV0gq/uePHBi5w/0f06Z4iUsoGoYzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509377;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AW9ZixD5cNO2m26jVJSeFjk0gXxayf3JZNKAAjjpyWw=;
	b=pERjN93w0rC7dQbvHcu7h1pLOu/Q1n5f5+eMFs7zJuIikzUe9okIlJ+N2xnp0ITwUHqe
	 Sh79nhTAL3EnEj5mg7N6Ay1bZngAoV4kXqVI1G8r7Kbao1MP52MtPSl84BXAE9R+q4O+Z
	 CmgaYypP9c4eTKJVg8IwcanIBjGasTdQqFqomjc93NQJX+a0XjwgV23azhSkizCYsHbyp
	 Kb02pfTKYfI7OH0HaZKD/jy+Q6x7aTrPbr53Y+YeXZyZ8G6KEphN1/+dgUFR3YUbLh/W/
	 8iax8KkWmwiJs8U14ok5gJg0QFeEhLGaEEC8UbUuiaNDHxFQD9Ix4MLwDbHh3PEIHgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="KR2J8e/m";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E77E606A331;
	Thu, 17 Dec 2026 12:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E77E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KR2J8e/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=AW9ZixD5cNO2m26jVJSeFjk0gXxayf3JZNKAAjjpyWw=; 
	b=KR2J8e/mg+fjqM9nx8pq0hrb45dP30socv5tjPv+qUjR4n78+TSYu+3mzGWOI+udq0AOz2R3Fec
	E2kYdSr7fprtc/X+2Mex8O1v8DFyc9mPHDZoDzF0/7sFv2E6Vmu5g+bqmP0Tko++Kb7K55YltcnqH
	PH5CRQEcTkeWSAmsUrF0KW4zxstFLGPOmcs1PkwHXm9GaZkXDLzqjNo0ho2LE7yM3RDDqqe0nj1FK
	MkS2An03U61ZyReMx2vhSEm0SAemOaU8gqDQeQDZTkAHCukMgwbUTcSmKlH/qKpZqNzHP6uLbSRU2
	32QHnwtfcLwfd4u2DWMc81p4RfTGNIvgI6Fg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAIX-0000000AJvR-0Zme;
	Thu, 17 Dec 2026 20:09:26 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:09:25 +0800
Date: Thu, 17 Dec 2026 20:09:25 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Eneas U de Queiroz <cotequeiroz@gmail.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Abel Vesa <abelvesa@kernel.org>,
	Udit Tiwari <udit.tiwari@oss.qualcomm.com>,
	linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, brgl@kernel.org,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org,
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
	Jesse Casco <jesse.casco@gmail.com>
Subject: Re: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Message-ID: <ayPQ9azbnW_l64Gu@gondor.apana.org.au>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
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
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 10:48:42AM +0100, Bartosz Golaszewski wrote:
> Most users don't want to enable the crypto features of the Qualcomm
> Crypto Engine driver. However, they still want it to scale down the
> interconnect votes to 0 when unused. Additionally, more features for
> this IP will be supported in the future (for instance: for secure media
> playback use-cases) but this functionality will most likely require a
> new in-kernel API.
> 
> The best course of action in this case is to split the driver into its
> core part and sub-modules providing additional functionalities
> registered with different kernel subsystems.
> 
> This series contains a single fix followed-up by a commit spanning
> crypto and soc drivers doing the actual split.
> 
> Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
> should go for v7.5 through the crypto tree.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Changes in v17:
> - Make sure to destroy the auxiliary sub-devices before
>   platform_dma_cleanup() runs (sashiko)
> - Link to v16: https://patch.msgid.link/20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com
> 
> Changes in v16:
> - Grab a reference to the parent module to prevent the auxiliary device
>   from being removed while crypto algos are being used (sashiko)
> - Fix Kconfig helptext (sashiko)
> - Link to v15: https://patch.msgid.link/20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com
> 
> Changes in v15:
> - Make the crypto auxiliary driver depend on the core QCE driver in
>   Kconfig (sashiko)
> - Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com
> 
> Changes in v14:
> - Remove unneeded MODULE_ALIAS()
> - Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
> - Split the runtime PM autosuspend fix into a separate commit
> - Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com
> 
> Changes in v13:
> - In order to keep the history bisectable, squash all 4 patches into 1
>   and update the commit message
> - Drop Konrad's R-b as it only applied to one patch
> - Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com
> 
> Changes in v12:
> - Correctly check the return value of __devm_auxiliary_device_create()
>   for NULL and not IS_ERR()
> - Fix a comment referring to removed ICC code
> - Assign the auxiliary driver name to the auxiliary driver structure,
>   not its embedded platform driver
> - Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com
> 
> Changes in v11:
> - Rebase on top of fixes queued upstream
> - Drop Tested-by tags from defconfig patches
> - Tweak commit messages for defconfig patches
> - Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com
> 
> Changes in v10:
> - don't pass a NULL buffer to sg_init_one()
> - fix byte order of the imported hash state on empty finalization
> - don't recompute the CTR counter in software for every request
> - reject skcipher requests with a too short scatterlist
> - check fragmentation for empty CCM decryption requests too
> - don't use a static loop iterator (duh...)
> - initialize the return value in qce_handle_queue()
> - Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com
> 
> Changes in v9:
> - Rebase on top of cryptodev/master
> - Rephrase Kconfig help text changes
> - Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com
> 
> Changes in v8:
> - Add a patch making the crypto driver *not* register algos by default
>   but only if the user explicitly requests it with the provided module
>   parameter
> - Use the "offloader" name for the crypto IP instead of "accelerator"
> - Fix device module table issues
> - Make the core driver use a list (despite it only having a single
>   member now) of child auxiliary devices to register to make it clear we
>   have the intention of extending this once we start the work on secure
>   media playback
> - Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com
> 
> Changes in v7:
> - Add follow-up changes converting the QCE crypto driver to auxiliary
>   bus, adding the core QCE driver under drivers/soc/ registering the
>   auxiliary device and removing the BROKEN Kconfig label
> - Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com
> 
> Changes in v6:
> - Handle all zero-length HMAC finalizations (like imported state with
>   data already hashed), not only the genuinely empty message case
> - Add an additional patch addressing the fragmented skcipher payload
>   issue
> - Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com
> 
> Changes in v5:
> - Dropped patch 1/8 that's already queued
> - Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
> - Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com
> 
> Changes in v4:
> - Remove remaining ECB and DES3 bits
> - Pick up tags
> - Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com
> 
> Changes in v3:
> - Remove even more algorithms and dead code in patch 1/8
> - Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com
> 
> Changes in v2:
> - Add fixes for the full suite of crypto self-tests
> - Add Fixes and Cc tags
> - Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/
> 
> ---
> Bartosz Golaszewski (2):
>       crypto: qce - keep the device resumed until the request completes
>       crypto: qce - split the crypto driver into core and crypto parts
> 
>  arch/arm/configs/multi_v7_defconfig |   2 +-
>  arch/arm64/configs/defconfig        |   2 +-
>  drivers/crypto/Kconfig              |   9 +--
>  drivers/crypto/qce/aead.c           |  12 ++--
>  drivers/crypto/qce/core.c           | 119 +++++++++++++++++++----------------
>  drivers/crypto/qce/core.h           |   5 +-
>  drivers/crypto/qce/sha.c            |  12 ++--
>  drivers/crypto/qce/skcipher.c       |  12 ++--
>  drivers/soc/qcom/Kconfig            |  12 ++++
>  drivers/soc/qcom/Makefile           |   1 +
>  drivers/soc/qcom/qce-core.c         | 121 ++++++++++++++++++++++++++++++++++++
>  11 files changed, 227 insertions(+), 80 deletions(-)
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20260610-qce-fix-self-tests-492ffd2ef955
> 
> Best regards,
> -- 
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
