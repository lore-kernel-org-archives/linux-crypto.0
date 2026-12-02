Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181034;
	b=FErUCeMJh+9P15YJJQNXcVPUz/hmuzdA6y/4UCqYHPGYCLsp9Dvppj6rHSdX/n30/vt0
	 uhWMYYYIh2qjUTwEstV5GGVRUbZ8pQfYF3MbfPk2IzUQ5YBMfTtaRR/kGfcgaVMUt4TPI
	 KKJ8dctojPF9ftcK/bFAMWb6cZqQh+tclBdxl1Kl0Q+jdINtw3dzXtkS6/eN0S9VCxXZ5
	 W91eASHJ8AmmSMgwaMvatqY8+f0jQds+sc4g4Hfxsar4v6SfCSyEXDQQ6V0rd02wiIp8N
	 KS6SHrNg+XbMAOM8F4ffZ1l3LXwE5IA4E+IyWMDJOiqgx/WHeQ8PXef0S5l/brnLDug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181034;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=DkzpJ/aG2D6lGZJQRWUxfMjRWjrE6en0WVXEixyVV9A=;
	b=z/vhdrEJUTmxyaqvNlTddgnpvs7G1YDLVNSTxzmYVxHorxJWrRCbU86kA9S1YKbY+Gjj
	 C3Xw3e3mybt/V6I3r9+wW4epJe6v9XXd+jFEEM1mvgNQHEeh6OfEayXpwMdTEp+h431X/
	 5mmlH14EB/6BOz45rppQzCgfYBvUkSyHIzBjBOBqk9TKFAupGuR/28olJd44jLcA72xzE
	 lUnWYH3MN7G0XTsRxjzKd4brwi304t7SkvREgsut94o/7ifJfbQnD3EByHeigCb0KFYXp
	 R9gOjm6cCNYgrO/ASi2eB/Rh4fOdyoEs4db2A1ZyTP4dnzVrdWOLs906Vb7xyUKF/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E26B0606A31A;
	Wed,  2 Dec 2026 03:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8DxOvAbjA9rpeokAA--.38472S3;
	Wed, 02 Dec 2026 11:10:19 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxmM0XjA9ry6k4AA--.44630S2;
	Wed, 02 Dec 2026 11:10:17 +0800 (CST)
Message-ID: <b83386e4-907c-4cc9-83ca-bca7dcdacf4f@loongson.cn>
Date: Wed, 2 Dec 2026 11:07:25 +0800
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
Subject: Re: [PATCH v2] tpm: loongson: bound the response by the shared buffer
 size
To: Fang Xieyan <fangxy@xiaopeng.com>, Peter Huewe <peterhuewe@gmx.de>,
 Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-crypto@vger.kernel.org,
 linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Lin Qiaojie <linqj@xiaopeng.com>
References: <20261202011913.65166-1-fangxy@xiaopeng.com>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <20261202011913.65166-1-fangxy@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxmM0XjA9ry6k4AA--.44630S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW7CF13CF47KFykWFykZw1UArc_yoW8Cr18pF
	WrC3y7Cry5Jr1xCw15tr45Zry3Arn8J34qgaykAa48AF1UJr4FgryUXry2gry7Cr4kGr17
	K3yvgF48uF1qvrcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUyCb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j0FALUUUUU=


在 2026/12/2 09:19, Fang Xieyan 写道:
> @@ -19,13 +19,17 @@ static int tpm_loongson_recv(struct tpm_chip *chip, u8 *buf, size_t count)
>  {
>  	struct loongson_se_engine *tpm_engine = dev_get_drvdata(&chip->dev);
>  	struct tpm_loongson_cmd *cmd_ret = tpm_engine->command_ret;
> +	u32 data_len = READ_ONCE(cmd_ret->data_len);
>  
> -	if (cmd_ret->data_len > count)
> +	if (data_len > count)
>  		return -EIO;
>  
> -	memcpy(buf, tpm_engine->data_buffer, cmd_ret->data_len);
> +	if (data_len > tpm_engine->buffer_size)
> +		return -EIO;

The hardware returns correct data and the transfer itself succeeds. 

The issue is that the DMA buffer allocated by the kernel is too small, 

hence -EIO should not be returned here. I guess we can do it like this:


@@ -20,9 +20,12 @@ static int tpm_loongson_recv(struct tpm_chip *chip, u8 *buf, size_t count)
        struct loongson_se_engine *tpm_engine = dev_get_drvdata(&chip->dev);
        struct tpm_loongson_cmd *cmd_ret = tpm_engine->command_ret;

-       if (cmd_ret->data_len > count)
+       if (data_len > TPM_BUFFSIZE)
                return -EIO;

+       if (count < data_len)
+               return -EINVAL;
+
        memcpy(buf, tpm_engine->data_buffer, cmd_ret->data_len);

        return cmd_ret->data_len;
@@ -58,6 +61,10 @@ static int tpm_loongson_probe(struct platform_device *pdev)
        tpm_engine = loongson_se_init_engine(dev->parent, SE_ENGINE_TPM);
        if (!tpm_engine)
                return -ENODEV;
+
+       if (tpm_engine->buffer_size < TPM_BUFSIZE)
+               return -ENOMEM;
+
        cmd = tpm_engine->command;
        cmd->cmd_id = SE_CMD_TPM;
        cmd->data_off = tpm_engine->buffer_off;

Qunqin,

Thanks.

