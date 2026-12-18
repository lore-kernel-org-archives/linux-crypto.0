Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579697;
	b=INEzyUrDloVsvshYTAYzE6Rk566WKIvA6KA30qD7UBcC7wuYP4cAYzo6d7sf8+yByBWC
	 dznamr4kYbdgrRW130mDcyMy8vnHLN68DrTKVAcVCAYzZgZYzTOkyCFhxBNvRI93sa5H8
	 XHPJJBW7uSSmEEWRZpVMeG5DC9zg+i8wQvtdDeUf0QoBXRlyrSVhfb90KO8zblM3Shtfn
	 jXoNWB4W4M9u91BDeVaRNHcfY9+C9ASNfxXyivdRkCdZv9ZSTKEdtyS9CeR3NlRygKi8i
	 0ZaHjKGLJHjx+sPQTJBImv1uCP/tJlgWSMJxwiiQMTvtNWrwKJBi72VUEr9tC0gm2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579697;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hhk9bHy/Qd3qd+yjLkpSifqvuSf1biXRzacCaNM4pcY=;
	b=H8TeVlSznbROjqzq+Z3KREOjnJE1eABMDlKuQhDLJCgL2QmplmnRPsBXmaVDAdntPCf5
	 vN85QyTKv4/QE4S4la6uX/iPV4CQV+6tH+F+VerN0f6/ZUayFNSoIo6a50neHtK4PBPCE
	 N3kwYg+/a8icZzvmiK7Dr5akePuOIUhIQdjv5AJ7+2xHhpUeSsH+4QdDIgmcxu8jD+NJz
	 sKkAhzX85z4w4eX+Ui2UQdR12pF0cT8naN9aHKsL/ycs6XB2WboYOrk9if/vefXzaIVQr
	 7dtF7t3/xj894pdsS3fjGmpVHi5Sx7lsmHs7YHmUomGRC33znO12iOtOGq+dkp9gTCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2b7o0lf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F25606A32D;
	Fri, 18 Dec 2026 07:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2b7o0lf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E9C1F000D9;
	Fri, 18 Dec 2026 07:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579696;
	bh=hhk9bHy/Qd3qd+yjLkpSifqvuSf1biXRzacCaNM4pcY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U2b7o0lfYF73o3+u1/KuYi5ToYPnzkbFhp2p5Pr5vu1E13mETJoErA/3uo8N4/Yz/
	 XHsLqMsye+Ki3KmrUTSGr5dW7HcECdCdIgl0p7ro3P7C4EYoaFrFdNcm14XzQE70OU
	 ltZPxSQjsaMPOV69A7ZT7S2o3I+pWW6PrVF2M67jCvux2Kkd3qhS5boZU4y1UFLsZN
	 6unW/MwfrgfIv1jfsS3W/N5/Haw2obuo1E8XvGM1pIk5LErY9cB/7MzapRtRnpoPvl
	 Q8dsGrVSv7CKVwugHojWGiJc6+PiQwwbSdLKWZyioMchNEfSLf18EFnJkW8uMidwBF
	 XdamFw6x/g2cQ==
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
Subject: Re: [PATCH v2 3/6] firmware: qcom: Add a TEE bus based ICE
 back-end
From: Sumit Garg <sumit.garg@kernel.org>
To: Harshal Dev <harshal.dev@oss.qualcomm.com>
Cc: Eric Biggers <ebiggers@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, 
 Neeraj Soni <neeraj.soni@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>, 
 Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20261111-ice-migrate-tee-svc-v2-3-29d19f6c92ab@oss.qualcomm.com>
References: <20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com>
 <20261111-ice-migrate-tee-svc-v2-3-29d19f6c92ab@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:11:28 +0530
Message-Id: <179757968833.13118.13801989760418265425.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7941; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=hRZHPDBd1CFDHgT9NANh9za6cSAvtnaerOLNjwJBJ+k=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVHq+uVfjnqf5IO+Nx8FZZkRW9TF3XLM46/5jz5MkmT
 +1Wx7SzHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRYgZGhoZ3Jj49DHfeL1n7
 9F2/7/KwhRMPJGU897cNjElt3jc58z/D//I5mQc5Nh7n7Mk/onLOUnSGztJH6xaksM9JOxp8vND
 +OjsA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> Add support for a TEE client driver which forwards calls from the Inline
> Crypto Engine (ICE) driver to the OPTEE ICE Pseudo-TA.
> 
> The ICE PTA supports both ICE Legacy and Standard modes. In Standard mode
> Hardware Key Manager v1 is supported.
> 
> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..1d0896c4bc8f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23011,6 +23011,13 @@ F:	Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
>  F:	drivers/soc/qcom/ice.c
>  F:	include/soc/qcom/ice.h
>  
> +QUALCOMM INLINE CRYPTO ENGINE TEE SERVICE
> +M:	Harshal Dev <harshal.dev@oss.qualcomm.com>
> +L:	linux-arm-msm@vger.kernel.org
> +L:	linux-crypto@vger.kernel.org
> +S:	Maintained
> +F:	drivers/firmware/qcom/qcom_ice_tee.c
> +
>  QUALCOMM INTERCONNECT BWMON DRIVER
>  M:	Krzysztof Kozlowski <krzk@kernel.org>
>  L:	linux-arm-msm@vger.kernel.org
> diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
> index 3ad22f8fc3e5..189ada7fdcd6 100644
> --- a/drivers/firmware/qcom/Kconfig
> +++ b/drivers/firmware/qcom/Kconfig
> @@ -25,6 +25,15 @@ config QCOM_PAS_TEE
>  	  Enable the generic Peripheral Authentication Service (PAS) provided
>  	  by the firmware TEE implementation as the backend.
>  
> +config QCOM_ICE_TEE
> +	tristate
> +	depends on TEE
> +	depends on !CPU_BIG_ENDIAN
> +	default m if ARCH_QCOM
> +	help
> +	  Enable the generic Inline Crypto Engine (ICE) firmware service TEE
> +	  implementation as a backend.
> +
>  config QCOM_SCM
>  	tristate "Qualcomm PAS SCM interface driver" if ARCH_QCOM || COMPILE_TEST
>  	select QCOM_PAS
> diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
> index 88ce74d74c3e..5ef64f17e6e5 100644
> --- a/drivers/firmware/qcom/Makefile
> +++ b/drivers/firmware/qcom/Makefile
> @@ -11,3 +11,4 @@ obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
>  obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
>  obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
>  obj-$(CONFIG_QCOM_PAS_TEE)	+= qcom_pas_tee.o
> +obj-$(CONFIG_QCOM_ICE_TEE)     += qcom_ice_tee.o
> diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom/qcom_ice_tee.c
> new file mode 100644
> index 000000000000..694aa05847f0
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_ice_tee.c
> @@ -0,0 +1,402 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include <linux/slab.h>
> +#include <linux/tee_drv.h>
> +#include <linux/uuid.h>
> +#include <linux/firmware/qcom/qcom_ice_tee.h>
> +
> +#include <soc/qcom/ice.h>
> +
> +#define PTA_QCOM_ICE_INVALIDATE_KEY		0
> +#define PTA_QCOM_ICE_SET_CONFIG_KEY		1
> +#define PTA_QCOM_ICE_GENERATE_KEY		2
> +#define PTA_QCOM_ICE_IMPORT_KEY			3
> +#define PTA_QCOM_ICE_EXPORT_KEY			4
> +#define PTA_QCOM_ICE_GET_RAW_SECRET		5
> +#define PTA_QCOM_ICE_HAS_WRAPPED_KEY_SUPPORT	6
> +
> +#define TEE_NUM_PARAMS				4
> +
> +struct qcom_ice_tee_private {
> +	struct device *dev;

This isn't used anywhere, drop it.

> +	struct tee_context *ctx;
> +	u32 session_id;
> +};
> +
> +static int qcom_ice_tee_invalidate_key(struct device *dev, u32 index)
> +{
> +	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
> +	struct tee_ioctl_invoke_arg inv_arg = {
> +		.func = PTA_QCOM_ICE_INVALIDATE_KEY,
> +		.session = data->session_id,
> +		.num_params = TEE_NUM_PARAMS,
> +	};
> +	struct tee_param param[TEE_NUM_PARAMS] = {
> +		[0] = {
> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
> +			.u.value.a = index,
> +			.u.value.b = 0,
> +		}
> +	};
> +	int ret;
> +
> +	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
> +	if (ret < 0 || inv_arg.ret != 0)
> +		ret = ret ?: -EINVAL;
> +
> +	return ret;
> +}
> +
> +static int qcom_ice_tee_set_key(struct device *dev, u32 index,
> +				const u8 *key, u32 key_size,
> +				enum qcom_ice_cipher cipher,
> +				u32 data_unit_size)
> +{
> +	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
> +	struct tee_ioctl_invoke_arg inv_arg = {
> +		.func = PTA_QCOM_ICE_SET_CONFIG_KEY,
> +		.session = data->session_id,
> +		.num_params = TEE_NUM_PARAMS,
> +	};
> +	struct tee_param param[TEE_NUM_PARAMS] = {
> +		[0] = {
> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
> +			.u.value.a = index,
> +			.u.value.b = cipher,
> +		},
> +		[1] = {
> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
> +			.u.value.a = data_unit_size,
> +		},
> +		[2] = {
> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
> +		}
> +	};
> +	struct tee_shm *key_shm;
> +	u8 *key_buf;
> +	int ret;
> +
> +	key_shm = tee_shm_alloc_kernel_buf(data->ctx, key_size);
> +	if (IS_ERR(key_shm))
> +		return PTR_ERR(key_shm);
> +
> +	key_buf = tee_shm_get_va(key_shm, 0);
> +	if (IS_ERR(key_buf)) {
> +		ret = PTR_ERR(key_buf);
> +		goto exit;
> +	}
> +
> +	memcpy(key_buf, key, key_size);
> +	param[2].u.memref.shm = key_shm;
> +	param[2].u.memref.size = key_size;
> +
> +	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
> +	memzero_explicit(key_buf, key_size);
> +	if (ret < 0 || inv_arg.ret != 0) {
> +		dev_err(dev,
> +			"ICE set_key failed, idx=%u, ret=%d, err=0x%x\n",
> +			index, ret, inv_arg.ret);
> +		ret = ret ?: -EINVAL;
> +	}
> +exit:
> +	tee_shm_free(key_shm);
> +	return ret;
> +}
> +
> +static int qcom_ice_tee_wrapped_key_call(struct device *dev, u32 cmd,
> +					 const u8 *in, size_t in_size,
> +					 u8 *out, size_t out_size)
> +{
> +	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
> +	struct tee_ioctl_invoke_arg inv_arg = {
> +		.func = cmd,
> +		.session = data->session_id,
> +		.num_params = TEE_NUM_PARAMS,
> +	};
> +	struct tee_param param[TEE_NUM_PARAMS] = { };
> +	struct tee_shm *in_shm = NULL;
> +	struct tee_shm *out_shm = NULL;
> +	size_t out_buf_size;
> +	u8 *buf;
> +	int ret;
> +
> +	if (in && in_size) {
> +		in_shm = tee_shm_alloc_kernel_buf(data->ctx, in_size);
> +		if (IS_ERR(in_shm))
> +			return PTR_ERR(in_shm);
> +
> +		buf = tee_shm_get_va(in_shm, 0);
> +		if (IS_ERR(buf)) {
> +			ret = PTR_ERR(buf);
> +			goto exit;
> +		}
> +		memcpy(buf, in, in_size);
> +
> +		param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT;
> +		param[0].u.memref.shm = in_shm;
> +		param[0].u.memref.size = in_size;
> +	}
> +
> +	if (out && out_size) {
> +		out_shm = tee_shm_alloc_kernel_buf(data->ctx, out_size);
> +		if (IS_ERR(out_shm)) {
> +			ret = PTR_ERR(out_shm);
> +			goto exit;
> +		}
> +
> +		param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
> +		param[1].u.memref.shm = out_shm;
> +		param[1].u.memref.size = out_size;
> +	}
> +
> +	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
> +	if (ret < 0 || inv_arg.ret != 0) {
> +		dev_err(dev,
> +			"ICE cmd %u failed, ret=%d, err=0x%x\n",
> +			cmd, ret, inv_arg.ret);
> +		ret = ret ?: -EINVAL;
> +		goto exit;
> +	}
> +
> +	if (out && out_size) {
> +		out_buf_size = param[1].u.memref.size;
> +		if (out_size != out_buf_size) {
> +			ret = -EINVAL;
> +			goto exit;
> +		}
> +
> +		buf = tee_shm_get_va(out_shm, 0);
> +		if (IS_ERR(buf)) {
> +			ret = PTR_ERR(buf);
> +			goto exit;
> +		}
> +		memcpy(out, buf, out_buf_size);
> +		memzero_explicit(buf, out_buf_size);
> +	}
> +exit:
> +	if (in_shm && !IS_ERR(in_shm)) {

tee_shm_get_va() can't fail at offset 0 for a buffer allocated via
tee_shm_alloc_kernel_buf(). Rather get the VA once right after each
allocation and reuse it here, instead of looking it up again just for
clearing. Also, the output buffer is already cleared above on success,
so it gets cleared twice.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
