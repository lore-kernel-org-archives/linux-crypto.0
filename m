Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626699;
	b=k7UmmTOxPHMVG9zg0Dg4bJobB0zLyLJPQmKH84Y2NKDAZgnLjpQpcXTn8nedI5EcKgfB
	 HsK3jvTss5QuraeoQwdVdiaGUIKjsAa5cZdJhn4LLDXvyG2EkUoQn8oSudu8pNAwV0GXs
	 wp7fKSgpC6rmPvjcnZr5QijnQIn1//Dk1qAWkV9AVxQfCVeue0CJQL3coG82gFbKvZ6vg
	 Ayg0J6tZqFQa2J10yHgEYekevpoCdIXu11Utd/bZvRmLUdfIjVKoihikCFwZf5bxDihry
	 Ksj7Qfe7MrIOTjExQsRyl48fXW7Uqq0qFsAsTODwFUCmKvVlwZR9ZGPCfewvl93GfPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626699;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=D8QnNqbaUjOPGb7nKMMw1iEA6LUgQbKX79Bpy7fOaXY=;
	b=eCtHvV44f0BxYoDUlcNouv2Gn/4vzt9TXljl4GNXVlQFA2TwGNxeXAKgTe8xSv2rmJE3
	 Q/eWww8ZX1cM4w/pmmy0tM7wVQ7ZSTjH0ej99ZV4CvYxF5tmmOjNCo7XOBKNFxYOwDqev
	 vnuXHxLvda8kr+8v2GPYN+vckPX4WKv6ELli/OcGi9FLMQa7tSoCSyMe3rn5uHkOwgqBm
	 uRZkPFUpPgGOvrBkhx9VwmzstH6IkEDfU5lXRFV4uaY7uFY1BnHXJAJcJv0am0ed4okbE
	 +Y+h/G1tbnz1AkOUpVfUEaNVpRF2EIjLLCyIqlI6TNc6pxohEPh9Fopbog3VxhkoV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81DAC606A31F;
	Mon,  7 Dec 2026 06:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8Cx+9EGWRZr2VQmAA--.1391S3;
	Mon, 07 Dec 2026 14:58:14 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxJs0DWRZrUSU6AA--.6504S2;
	Mon, 07 Dec 2026 14:58:11 +0800 (CST)
Message-ID: <40de5e0e-0f5f-4628-aa6d-2b2670ffed40@loongson.cn>
Date: Mon, 7 Dec 2026 14:55:21 +0800
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] tpm: loongson: bound the response by the DMA window
To: Fang Xieyan <fangxy@xiaopeng.com>, Peter Huewe <peterhuewe@gmx.de>,
 Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Lee Jones <lee@kernel.org>,
 Huacai Chen <chenhuacai@kernel.org>, Yinggang Gu <guyinggang@loongson.cn>,
 linux-crypto@vger.kernel.org, linux-integrity@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Lin Qiaojie <linqj@xiaopeng.com>
References: <20261204155246.60786-1-fangxy@xiaopeng.com>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <20261204155246.60786-1-fangxy@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJBxJs0DWRZrUSU6AA--.6504S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxXry5XF1fXF43JryUZF4UJrc_yoW5KFWDpF
	WYyw15Crn5tF18CwnIy3y5AFyavFyrXFyqga97Aa4UuF98twn3Wry8Kryaq3429wn7JF1I
	qrWkGFW8uF1UZrcCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2T5l
	UUUUU


在 2026/12/4 23:52, Fang Xieyan 写道:
> The Security Engine MFD driver splits the ACPI "dmam_size" DMA region
> into SE_ENGINE_MAX (16) equal windows, so the TPM engine holds at most
> dmam_size / 16 bytes of response, while the TPM core sizes the recv()
> buffer from TPM_BUFSIZE and may raise that constant.
>
> tpm_loongson_recv() only bounds the response against count, so a reply
> longer than the engine window but no longer than count makes memcpy()
> read into the neighbouring engine windows of the shared DMA region.
>
> Bound the response by the engine window as well and report -EIO when the
> engine returns more than it can hold.  Publish the window size in the
> first reserved word of tpm_loongson_cmd, so the limit is also available
> to the engine, and load data_len once with READ_ONCE() so the checks,
> the copy length and the returned length use the same value.
>
> Fixes: 5c83b07df9c5 ("tpm: Add a driver for Loongson TPM device")
> Suggested-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
> Cc: stable@vger.kernel.org
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>

Reviewed-by: Qunqin Zhao <zhaoqunqin@loongson.cn>

Thanks,

Qunqin.

> ---
> Changes v3 -> v4:
> - Drop the probe-time rejection; it would stop probing a working platform
>   once TPM_BUFSIZE grows past the engine window.
> - Bound the response by the engine window on the receive path again.
> - Publish the window size in the first reserved word of tpm_loongson_cmd;
>   the structure keeps its size and layout.
>
> Base: d998a300b881 (mainline).
>
> v3 discussion:
>   https://lore.kernel.org/all/20261202114445.37551-1-fangxy@xiaopeng.com/
>
> Boundary analysis: data_len is loaded once and must not exceed either
> count or buffer_size, so memcpy() reads [0, data_len) from inside the
> engine window and writes [0, data_len) inside the caller's buffer.
>
> Testing: builds with W=1 for ARCH=loongarch with CONFIG_MFD_LOONGSON_SE
> and CONFIG_TCG_LOONGSON enabled.  No runtime test, as no Loongson
> platform with a Security Engine is available.
>
>  drivers/char/tpm/tpm_loongson.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/char/tpm/tpm_loongson.c b/drivers/char/tpm/tpm_loongson.c
> index 9e50250763d1..59f3947bec5d 100644
> --- a/drivers/char/tpm/tpm_loongson.c
> +++ b/drivers/char/tpm/tpm_loongson.c
> @@ -12,20 +12,22 @@ struct tpm_loongson_cmd {
>  	u32 cmd_id;
>  	u32 data_off;
>  	u32 data_len;
> -	u32 pad[5];
> +	u32 buffer_size;
> +	u32 pad[4];
>  };
>  
>  static int tpm_loongson_recv(struct tpm_chip *chip, u8 *buf, size_t count)
>  {
>  	struct loongson_se_engine *tpm_engine = dev_get_drvdata(&chip->dev);
>  	struct tpm_loongson_cmd *cmd_ret = tpm_engine->command_ret;
> +	u32 data_len = READ_ONCE(cmd_ret->data_len);
>  
> -	if (cmd_ret->data_len > count)
> +	if (data_len > count || data_len > tpm_engine->buffer_size)
>  		return -EIO;
>  
> -	memcpy(buf, tpm_engine->data_buffer, cmd_ret->data_len);
> +	memcpy(buf, tpm_engine->data_buffer, data_len);
>  
> -	return cmd_ret->data_len;
> +	return data_len;
>  }
>  
>  static int tpm_loongson_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz, size_t count)
> @@ -61,6 +63,7 @@ static int tpm_loongson_probe(struct platform_device *pdev)
>  	cmd = tpm_engine->command;
>  	cmd->cmd_id = SE_CMD_TPM;
>  	cmd->data_off = tpm_engine->buffer_off;
> +	cmd->buffer_size = tpm_engine->buffer_size;
>  
>  	chip = tpmm_chip_alloc(dev, &tpm_loongson_ops);
>  	if (IS_ERR(chip))

