Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526734;
	b=OPs/HF6g28j9uxHaqOcdfy66tk0t8pGoPayiBdnoAuWUuhTNw0217GAhq1D+0Wr6+Djg
	 YKlbdzczpqci3Cgq7vwGt4kYFs7bXmcv231q4Q1G/4gSTyDNVJ80mn6F7VDmPkcwndrkk
	 FVxhQNEgIFCsTdLTmFAlz57hORnU8aWxKnVyZ+mikEamUvBnvH++uORcPvJAZmVGyPQWu
	 vn4D+FPy7ODldGRx9ucR36zG4lUf04f5ChSgjDyEiDlwIB/JPtFqO9j4j7lwpYY+bpPDJ
	 UHJtnFPRKO6v+V9+eNuWqvDx2HSd1MQ4eWUFI+pc9ugqI8unxiql9XpXiVZ91XoRrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j9RO8nsixiDiCvb0FTTbrvPgoqGM3CBkYcYsOrBnKDU=;
	b=wnFVU0bfPgarUG6Pg3uIyi3tp7x67BFs70eiwZSi1SOApyoPWBgRtutQQsq40b/aCFc7
	 c5O6ER5QRp2s5EZs+PxewU4oW6/hgsoC24TlXtWUKNMgPxQEpWtA6Y8zl86yD1dZ7qaU2
	 lVHpzxVShJFHRpoGo7PP2qSopdcYV5X7sK0ZIsLeEiYWygjEvDum4jbRQ/gZefJtYLZf/
	 7QKjW5IT1kkBuTJppysqov+l2lLkEiP8ow8HGZXLCN66Hwk9HWzb3V4FdyxK3foFIagZw
	 Pe61hJiHv/VP/UUQBKjyjyFxyFi5zF32AX+WrR2EhZJ5EpOh126bbVrzA6LHhAjCtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J0nBpUW7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369EF606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 06:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J0nBpUW7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so53408935e9.3
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 22:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798526731; x=1799131531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9RO8nsixiDiCvb0FTTbrvPgoqGM3CBkYcYsOrBnKDU=;
        b=J0nBpUW7t46EQ9Bek1yru5Abx79pD74rH5qkWCu2Pj+sdcy3nUdexYy2rz0X/CppYq
         /XL1XDILg8dGaJVxEI8MUYE4QlKBU0C7+GceWuZ6RWyixoW7b1fjFc9khQerX+m8yqQu
         A4OASEW6k5qGMog70YI070YCYPIQaazPdcLHttdn2Meq3QR1Wyo10U9rQcafopidu07W
         hfjXOU644QR8I46qJv5253yhEuB70nXOU6Md4Lo9f7JX50qBUAZOE3R/qrIG+ZFRQI8q
         DnrPv+4b6Af1dKuTdwEbvOj6xG5g60Ngon1Z586y1tpDjWfWNmS/2Le+E3g1aEdT/46D
         mzCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526731; x=1799131531;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9RO8nsixiDiCvb0FTTbrvPgoqGM3CBkYcYsOrBnKDU=;
        b=XBpL7G8lxG5t62VJxoFumNRAgjNFOf2prdD3y2UsNquB2hQRMCnwNxcLYP16nWPlBU
         sZaUu67wy6A3xRxapWGpqtx7+zm9gqSRQjeQYWmWK/91VNNsY9acZ3NlPKwVcaZHAsxe
         jXDFAJF5ufrFudKk1PSIdRcz0/MrVJPf0tt03pdxe7Z1S1UDHu8ZiItblugEyyI4DRpq
         BfVrZrtO3PmFtpycb9eRcXoGbOERzox+e1uOlVo8XCwutPLaZdVuLRYO5ma1l1C19AmS
         Bqd6/e11QmmwSjlqFiFTBGz1Bwa5xepmBz38RSd/9IBYzBtGBWEtA4s0ohnb78UsEhmb
         Bj4w==
X-Forwarded-Encrypted: i=1; AL+hErEdMpQz9scEAgvqy9vgEOik9xYPBNHzuLGeYbTFrKyMJkg7IOBuqg4SpnccCF5hEJqSqpLGocX0XbKSHCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWMPgVFSumrrgJcdKLnbkBxdAAadNyoT12Mk/t8LX+T69Op18q
	WUwDo89iz4teeNQvz/w9C4vlUWETcm/Ngpc6C/gk9udXaxwrx7b2Jygs8mKdK2rT4QI=
X-Gm-Gg: AZFdTZcdBhv8ScGaQnYryBOlk5tWLNheL6HsGRv20K5yWBs3J0GKf2aOnBt6B6IeYS/
	s7FDfw3cVl7LkQthTP46Pn/d0jkV6MQbw+NFMxJorgCiNTMAAbOdm7XJCiociuekjVMHgCsA4S/
	vbf2iRuT5L+oS1NrUTistWNoc30CvBeJLCnArj+18baXMs679M4lxajFvC/xglE6g7nCaWj0cou
	Jlmb8eQ6CriUPHIA4Hq03ekEqJUhGU5iOzpcxfeJwHkY1NE1L4sRhe+zVbV2HZAqUSEFW/0ab/F
	V0poDOtJ5EDqD68J9TJCNsRIbbRmi//GIbqMmq6cO+9kk8slYlVJWZjkVsIU7b+65PMXdgSbDXq
	a7OybLiE75eOggUiaBTzCyFYWqN6zDzv8ya8Yr+kUmO34QljoHfogMj4CPmgSKew9dz/CBTp/Ub
	vbdf27lFYWv9759fhu+fc1SYXcbXabZbDmc9ld9eXoH/t2JZ+H05vw9E3MrKqEvrUiYlh8kfAwn
	AI8vc6wV7ZV2ONZKfwEtBIaSPFmj9lo4vVhwqkmPCfBKE+it9JJrqKACaz2Pdck99aLuy1xPXly
	5xwRciao/TMMDn3zyEmmwKc41Qas62bR/CZAWDAgJzNz3NPMKnqLXGQ485BVGzln37MJiNQWsRl
	FUHzVkKYX4dKjlSSZm34avJt+
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr307649815e9.9.1798526731300;
        Mon, 28 Dec 2026 22:45:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f? ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm32477017f8f.3.2026.12.28.22.45.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 22:45:30 -0800 (PST)
Message-ID: <5d60cd39-9f13-44c7-8936-4d9ec1ef91f7@baylibre.com>
Date: Tue, 29 Dec 2026 07:45:30 +0100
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
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: Re: [PATCH 2/2] crypto: engine - do not wake the pump only to go idle
To: sashiko-reviews@lists.linux.dev, Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Iuliana Prodan <iuliana.prodan@nxp.com>,
 Chenghai Huang <huangchenghai2@huawei.com>, linux-crypto@vger.kernel.org
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
 <20261209165444.627291-6-jmhautbois@baylibre.com>
 <sashiko-outbox-259268@kernel.org>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-259268@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 18:24, sashiko-bot@kernel.org wrote:
> [ ... ]
>
>> @@ -55,7 +56,17 @@ static void crypto_finalize_request(struct crypto_engine *engine,
>>  	lockdep_assert_in_softirq();
>>  	crypto_request_complete(req, err);
>>  
>> -	kthread_queue_work(engine->kworker, &engine->pump_requests);
>> +	if (!engine->retry_support) {
>> +		spin_lock_irqsave(&engine->queue_lock, flags);
>> +		/* Nothing to start: go idle here instead of waking the pump for it */
>> +		idle = !engine->cur_req && !crypto_queue_len(&engine->queue);
>> +		if (idle)
>> +			engine->busy = false;
>> +		spin_unlock_irqrestore(&engine->queue_lock, flags);
>> +	}
>> +
>> +	if (!idle)
>> +		kthread_queue_work(engine->kworker, &engine->pump_requests);
>>  }
>
> [Severity: Medium]
> Can clearing engine->cur_req be folded into this post-completion
> engine->queue_lock section to avoid a second spin_lock_irqsave() on every
> non-retry completion?
>
> Under queued workloads where crypto_queue_len(&engine->queue) is non-zero,
> idle is false and kthread_queue_work() still runs, so this regression adds
> extra lock contention against crypto_transfer_request() with no wakeup
> savings.
>
> Both crypto_transfer_request() and crypto_engine_stop() check engine->busy
> rather than engine->cur_req, and crypto_pump_requests() returns immediately
> while engine->cur_req is set, so engine->cur_req does not need to be cleared
> before crypto_request_complete().

Right. Only crypto_finalize_request() and the pump use cur_req, and a
pump that runs before the reset just returns: finalize then sees the
queued request and wakes it again.

> Also, waking the pump whenever !idle still queues pump_requests if a
> concurrent pump run set engine->cur_req during crypto_request_complete()
> while the queue is empty.  Clearing engine->cur_req here and only waking the
> pump when !engine->cur_req && crypto_queue_len(&engine->queue) avoids both.

Agreed, it saves a lock round trip on every completion and that extra
wakeup. I'll do it in v2, after testing it again on S905X and under
QEMU.

Jean-Michel

