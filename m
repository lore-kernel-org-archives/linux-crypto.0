Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250912;
	b=OFgOjcCsDmn+nlSBmtlkqqImJUmGdjq5A3Vk9DHBT2QJzcPXQEcIw0Hl+i3pd5Nm+e1D
	 isnC2JH8K37q+kXrseY+EZgiA9yoXwmgU13T7NJCh6meMnrV0kJJGogDVLjMnctFUleCR
	 YaiLEeJW2o7NF0P/a6Typh53KUh14DZ3ZEOKc2K1HcwExTMC4ECaY/EvOSviNeRYccFKw
	 smsKYCFPHzzqq8l1jFpY3ncrCJFrMp7JBSz3hFlRUn2VDgX5FB8XIgJL/35DF8zi5vtB4
	 bkJlchEqb/p8LgRjAVs56z8npi0sVTL++wU8fkyiDQvxf2kucll7oR3c+ZmAZc/SLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7+HpelOjCF+Z+rQGJiKJXTJGDiM38HAayEeN1rZgc/I=;
	b=ArneFQzqxDQgCjS1rVNNUzzSF7yFzv+8DChc9njlTOPgCT02unoGnFJeBkKx1uKXlnFr
	 NV8ambpaWjs8VeWAluKvyG3Jjh+mQiQphCNCM8PeJrF4/OhPfF0UG6SWZgKwgWVIqc9jM
	 il7ZsRq5L+v5trzxXQ4DC0O2N3zdSsbpRBqtJtpmQ2/dCbACLJ0V5VR55LI0TDeum5U5i
	 OZu+KcJ8uaxdZWI46JMN7u8GbE0NUvAI03SlKIdPfJBePyFRCqwuz5SD58cFuxBYv1U1e
	 YTTVTWxQ0EPXKzpeRyGWNb4TgsekaIQlYyQ+VKHwhQCQxFG8HE6s6UlDOEZUuVkurOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi2C1NQn;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E3A606A322
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 22:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi2C1NQn
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so106151065e9.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 14:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250910; x=1796855710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+HpelOjCF+Z+rQGJiKJXTJGDiM38HAayEeN1rZgc/I=;
        b=mi2C1NQnEJ5k0HuCgNSeUEeDAxIdfW1ZWpdUTDjhBrxPXtCSaQInbTfayYcj4Mp/L1
         j3jLB3IDxUPlL5rIbdaK5YT4CiuLm/z/xscDRlufPlDg75/sxWWRlavQhdPD6HoZJ3r9
         b7nuUA5PyY92/38D1iuyznczg7h4/sVw4O3j9o+kvpI1UpJmqmcx6C+eBHb4QUkg6n+5
         0xBhoo95kpjRaNSShvMwTfOHR9jHZdry2osygicXfAMCQjduswzYhZthVBSp77O/RrT0
         o64j4pAtytDnK5Lp+3SBbhVopKfa6rB+yWsQQcdmG9yDP2gSetPaluSjRSRTqhAq/G9l
         ZPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250910; x=1796855710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+HpelOjCF+Z+rQGJiKJXTJGDiM38HAayEeN1rZgc/I=;
        b=roDYFxSVc3ALe5YHQ3vRSp4XJhGl78EtV9uOnl2ZMgFPgR6QwYWXzfRfXR34IZLJ2G
         /MRWzGJntu6vcuDwxo415oXVrhzqR2hJ/+V6GUJfj/JRa8C/5BbWq+nkHULMioyfaxNC
         wSv0A3f8yZNl0S5luBiYMG7SaJ58lHHf3TA1j2Dk+U4iPjbCnxChhiGEgdJQmjPcx872
         aLQ+QAtZ1ukBmo8kJyN5KJw/kWXBXT6ruQZl2/4pKa7HUvlLs3kKmtpAJeGsi7r7ci5+
         T9gALX3IeQSMXsp/GriCQAweukhn6c9+5dc+WYauJZ73/gAuqPo+9njopvgsmCRkTun6
         UOdw==
X-Gm-Message-State: APuU4Z9rtPYCuyJwAXD3+3LHq7RiQy0TLjY7L2JNSzcMXI2UM+2ufTvk
	DAFQnpNRJVPuhVYcxoMi+SBy2FJ1Lm2KQhAVCk9eV3MQ2LkuOnCWh1TQ
X-Gm-Gg: AZFdTZcIcC3mAb0mxTDhW9kRjL0amCyeL042QlBIQ21o0le32bpUGpU3TC1l1Lv/mB+
	eFD6uRScdlt7HvVFODyXmp6sm4RQihiWauFfhQ9cpfb8KMNGAO2/AVEwDhUw4oiL3JqjQvSQTiD
	6Dj7A6Eqzu9hLdW3iGpS9F/x+/b49DQ3squpOJggDTzk2kIWgmPBwMIRG4mXIvtwLFvpPRdrSzO
	UJ+J6n6UVTdNwbNu9wMnC0UR431AxgKfLuZEVmi8dmk9dCKBI2TutBsVQn02ebZSwnqheFpgK6R
	WdtvZecbCNBEn6vGyAa6ACM0AdxmukpORsqxaMm56F7f6aFEUHIxCy+Im+yMDKRgVe9IRJR1eCL
	aThPJLNRKVhR5a+V4BYVnQGVTCL5kOdn3c/kQdmbsRm0rLl9zC+OWnfsNlhHYZMV2umG7rM5Zmo
	8Qq8CDumZXSgs/y23c5Lwwje+m1kQMS4BjYdu7a8Cf4xU6INo0moHYz/wCGmQggYdttqJsHWE1O
	iSJLj6OuIoDFa2DtTrKbDNj7EDCxU14bsm0DLQ69QGsJu2puJZGrJmS37YOg9o7GRZbKSOmvJkk
	kal2pEgufywuGB2skLrskBc3Fvu8N88VbBlb3wwopITLYQSlF5LCJNenppUEJA4+jFPuW/XCJJ5
	UxE+eE1ufdqLQa7X8h0awimZFxX5AaG/seFjf+goWKfDw8hDvgwNJoaoDOnWXdOcyic8smc/0ER
	IPsDNNKUbeH3XuMJXMbAXqcllSAgm8pjCn4wnbBIMa8rwSWel8dQOVuQ==
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr846833705e9.18.1796250910183;
        Wed, 02 Dec 2026 14:35:10 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm419711565e9.0.2026.12.02.14.35.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 14:35:09 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	"David S. Miller" <davem@davemloft.net>,
	Arnaud Ebalard <arno@natisbad.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>
Subject: Re: [PATCH 0/8] crypto: cesa - fixes for the Marvell CESA driver
Date: Wed,  2 Dec 2026 23:35:08 +0100
Message-ID: <20261202223508.57908-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128044050.722617-1-rosenp@gmail.com>
References: <20261128044050.722617-1-rosenp@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rosen,

I tested the series on a Turris Omnia (Armada 385, TDMA path) with the
OpenWrt 6.18.64 kernel and Haoxiang's three hash fixes from cryptodev,
driver built as a module. An AF_ALG test compared about 30000 hash and
cipher results with the software drivers, with one and four processes,
and I ran the full self-tests on insmod.

Without your patches, HMAC was wrong for empty messages, block-aligned
update/final and everything from 64 KiB up, plain hashes were wrong for
65536 + k * 1920 bytes, the self-tests failed hmac(md5), hmac(sha1) and
hmac(sha256), and rmmod warned in free_irq. With 1/8 to 4/8, and with
the whole series, there was no wrong result, the self-tests passed and
rmmod was quiet. For 2/8 I only checked that the unbind file is gone.
5/8 to 8/8 did not run, this board has TDMA.

Without Haoxiang's fixes the stock driver oopsed twice in dma_pool_alloc
during the hash tests.

Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com> # Armada 385, 1/8 to 4/8

Josef
