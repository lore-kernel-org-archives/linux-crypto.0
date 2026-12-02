Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174872;
	b=qtfiitkZJny5z0+ueMedJyLG9WBGGIINVpg+gXUnpNUAqc3rFbZRZOTvXlxQtTMfadzW
	 I9xHn1nYSUxd7CBQmqQVuf9AjVAqTeQ+jXp2SzV2WTOCmIAqg3CbrTq7feQ7Kz7nBin+R
	 Wh59HCzQ9Tu5S/SSThAunMyqYZGD/bZ30cZhmZA/5wqtxvJX26f5XS+7/ox8EibbxpK8Q
	 RVRJ6rGD8kT3LWxlKvuujL1cTzy1hojLEFRTE4kxsyV+Q3d1Wca6ENyXEJFsGT2uTUa6Z
	 3UCOXwZ/k6v+TmTVuuoXac98vFNShXbG8ncHJDu/1jVN/WR2B5HUxkHmmlelOMW/fHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174872;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=aIway9RM1ij3MVYf1XR0g9HIxzFLDg9h3XdH5AXwUx4=;
	b=K+w6Jpvo2lSryXjMLGLo2S0wmbtfSMmFvviJACRwPCjag5rIB/DTLEm+h518T7ok4qs4
	 heASJxbj3bNmKgUpITeC3iZM2Qb5ZtCCFMMUlRaSs9LNkWSmTNs3b7tsCmLLeikOO+tOz
	 KZbXMjHuIcObs3EJvEaYvsDRWTQFPcqkYVk6FMhFHD45849EEy9sirabK8NF62o7Oufb3
	 g2jGh4CkNvGtDt78G3IiX+lZBZwO/18F6Np4FhZCr6uh/Ulv//5mHq2btifX+oS4xwx0i
	 VPMFkUePfUPW4mJubV7wcT7CFg0FTkSf0dERoGhuPgPj77M0xLBhO1XvIdMIkz01dsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="gpLG5XR/";
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A68B606A31A;
	Wed,  2 Dec 2026 01:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A68B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gpLG5XR/
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=aIway9RM1ij3MVYf1XR0g9HIxzFLDg9h3XdH5AXwUx4=;
	b=gpLG5XR/p54OO9YQqVi+fVFzTqaASlLlYfbAsxpKFDA73bXKy8KBrCNccSpIDRQfdjC+Qdwua
	xU4oHC0QfbO5GQwg5JJn1LApjFp6w5qeUiB/e3lYc9ww9xwCnxuen6AmY8n1uMrT34gAfJUq5Gv
	Zm49oTPsKgFj9D6xjy7XfXI=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jfKpl2sRbz1prLM;
	Wed,  2 Dec 2026 09:26:23 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 396EC40561;
	Wed,  2 Dec 2026 09:27:47 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:27:46 +0800
Subject: Re: [PATCH v2] crypto: qat - fix missing DH public key validation
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Ryan Prinz
	<rc4d5a@protonmail.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller"
	<davem@davemloft.net>, <qat-linux@intel.com>, <linux-crypto@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261124141238.1743680-1-rc4d5a@protonmail.com>
 <awcjJ8/jvscOuCLl@gcabiddu-mobl.ger.corp.intel.com>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <339b4365-d60d-2c4f-66bf-c6d1fcf4c64f@huawei.com>
Date: Wed, 2 Dec 2026 09:27:45 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <awcjJ8/jvscOuCLl@gcabiddu-mobl.ger.corp.intel.com>
Content-Type: text/plain; charset="gbk"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/11/26 2:04, Giovanni Cabiddu wrote:
> On Tue, Nov 24, 2026 at 02:12:54PM +0000, Ryan Prinz wrote:
>> qat_dh_compute_value() passes the peer's DH public value into the
>> hardware queue without checking it. The only checks on req->src are
>> on length (req->src_len > ctx->p_size); never on the value itself.
>>
>> crypto/dh.c's dh_is_pubkey_valid() is the generic software check for
>> this: it rejects a value outside [2, p-2], but only when FIPS mode
>> is enabled, and only for callers using the software implementation.
>> QAT's hardware path has no equivalent check in either mode.
>>
>> QAT registers "dh" at cra_priority 1000, versus the generic software
>> implementation's 100, so any caller requesting "dh" gets this
>> unvalidated path whenever a QAT device is present and the requested
>> modulus size (1536/2048/3072/4096 bits) is one QAT supports;
>> qat_dh_set_secret() only falls back to software for sizes outside
>> that set.
> Would it make sense to have a provider-independent check for the public
> key in crypto/dh_helper.c instead?
> 
> This way, software DH, QAT and HiSilicon HPRE, which all register "dh",
> could use the same check (regardless of FIPS mode).
>

Yes, I also think it makes sense to make the change centrally in the common file,
rather than duplicating it in every driver that registers the "dh" algorithm.

Thanks.

> Thanks,
> 
