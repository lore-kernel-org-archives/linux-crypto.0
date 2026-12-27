Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412065;
	b=o9X6YaKhfKPwXTxAIbrryWQys+8Mk5jsoAm7/gVB9W6t/4SxEhY+XXv/83c+YC8kL0T5
	 2/GdCZqq3SCUifbCJc2HDZSzbkpyf96mXVpvtb/kbeUxg07L0Y9j+Y5cH7t63UdeEdf6z
	 /Zga+ySV1IwXdDIWIisyMqxJOKWFyx1EqTPi2ivayR0mvIBjx9rZk0F+4mRDT+ANHUZzg
	 lHJIfnzCTPsiwHPnAfVNu2wFp1A7MdJ6oL7pC6P7ie8/LIdqJiEjRjMVXosg2aNPSUGJx
	 D7cr439IAvYxkjETl2TbeSpj5CcekSrLXQxvXaH0JGwPNef0BGgAeCcsCYs1QEIcjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x136H+CiD3y95ieYWq+9ekkOEIBeyC0cMG9kj6qpKx4=;
	b=AiOcMulrhHJ9lknyqqtfIXeDzb9gplDMNJR71MeaJxUBu9MS2IqLrLRKvbA8SXxKTcyA
	 49khLZzLRDWo/Je2TQPPEZ3Cw01tIZicIsL8KncvZC6FWo6mqkDc94lDygeF0j8qqxxvU
	 0WB9EXwjrUyTIJK1Ad77JflxaOVDlj8YPDTXpiYMIKmrmvYViNJ+uFR0G8b6J6BGDFqwS
	 IpdnsvAKsbCbBVXkFmbB6Prx01wWu3/n4+V1v8tIQpA1j1xwD2iyl/1UELOurswoHDseE
	 YbqoCLLfJIXiRcDGrLqn5Jv0WXzKoJpfUYhR1JM4G/s5UNUCW+4ojT4FJFog5xV2l4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHXKkDhR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE765606A32E
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE765606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHXKkDhR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso10561359eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412064; x=1799016864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x136H+CiD3y95ieYWq+9ekkOEIBeyC0cMG9kj6qpKx4=;
        b=qHXKkDhRL2QFmGuoxsbjiO/V4WwbR81j2BTlIS1E0knFJUJSJ6u9LDTTXFkZEOZesG
         aR/4vhkFDV2v7W0PxsCq42PC4y8FygIr4vKpzmMQDgBw5hZQJAi+t+UVpbQGiaT2bIvA
         aUt+DwMDkB4MdnM2tSYjDxjxeISyAKjsdaYcEgOx7ydxxmJZ1Q2crnH6N/kkOSRFvgdD
         NOrPbMoaMShMxu2SzstzzGLC2yckWOFE5+uUEmTX3xtpnIkjV4ZeH0vakdMbpCcu88gF
         8p0oVrCIpjIEwVF88lngM/QFBJlKb+PQHFd+45NYy+1kuBJ7KXS0sCgTFAmDJl7PtFvK
         51dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412064; x=1799016864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x136H+CiD3y95ieYWq+9ekkOEIBeyC0cMG9kj6qpKx4=;
        b=CLNlC65jSr+jMhyyzG1afJW1YtexbrKJM/fn7twa/c2DllcROlf41EEpw4kJ037kcE
         9VX3JFgk01LTPHdQ8cPbDJkLwV9icpdmZYp9BKFt5RGtHGlEDJoelkxPzxc798CsdvqY
         thEBd1kRmia+7jneFjKPF60LBGP5MBHLeMAf4UycSP7k4aO8MwjE44zkWOaujfVnrUdw
         i6lE3Tf9x4XBEZ0Pd6J5JQT8ZzHBqY5c/H4N39WhtLhexgQvMxMdS05TINOK7P07Ph4H
         bTmXqM6ysZ6JpXI+cM0sbyh+cR6quoXLuTP2aiEAm6sXOntwzYKiEpx3WKQS752+IQCE
         2PRQ==
X-Gm-Message-State: AB4q+uGXr0beJn5H7sMhcrR9uaDbJShGpGK+xbSem+xfF7fvlN9QTOeu
	Zc+rbgswy85g+NFgdwN0D+T2ZdBatDJppi94Tqy6I3dk4UpkWnRyX5TQ
X-Gm-Gg: AZFdTZdeuICqC42z/FS3d5LEwlhhFgTXZhlIyDfiSFLV8KeO1t9tjvUR3KuoVoJxBQL
	twKc8dd8LiOpR6sH7m3ybGxvmkbfwjcmpHXx9pQyZjQKyLFIJk0sU3PwWkwmkN0Turvt9z37wZM
	ORL3pgcdYmW3mr4W+0ArmIFuWarIz9Z9jExb0vFEUdgtUPjqh4uYcbJU482dtSsoTWwPjSLoFTD
	KyP6AUjsfXMATeCTFDKwP5ZKvjKqij8NRJ2QtGQgVnbICS3KKp4r+av7Z7efl44AEW+ePqM+uwC
	ldfmZLjqG3kqrpjvu2QKN46J6sx/1hgBrYOjAFxlOQ7IwkqyZAdK76c85gcrDSJOHRDm6jf7CI3
	IdMX1rYLwtHjQGBWOYyrLjtadtCYWbb9yYhVeHrW8HQCwEo2MK6KPctgN9pxMio3N1enJgatnhN
	33iU/oOrtmOwpA3mZtJrqs2bZfuTWmqo5LrKq3gY7KI/uur4kSP9BE6XY3xWzp3yFHTqNfQbjRb
	IH8nou/Ac54vb+ZTh47kHYpv2XFflBXZnjWBzRhcxJdCqLk3yz5p+EC/VyU6C/aIqpLyqJ6Y28i
	cKO1QmvS+UYd2ciSEtqhGl2ysYaeycQ32zEk/OleJ/2aMK3W+ZPVlozIASDByJv+xxRKXqr5ydg
	h4zVTxk9SZBbrXfzgM5vX+md29w75srDnFakOXuGSwRFzVjdCu5ycJloxO7xrKRReqkjc9eVvWJ
	HsSABhJnKVLxWCzKqyLRrqCrI+B3r+gz9z1wz/DskVto3QDdDhH4ZrO6RpVRk=
X-Received: by 2002:a05:7301:578e:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38b278395a5mr24298363eec.28.1798412063995;
        Sun, 27 Dec 2026 14:54:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:23 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 7/7] crypto: amcc - wipe the SA key material when freeing it
Date: Sun, 27 Dec 2026 14:54:12 -0800
Message-ID: <20261227225412.63191-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225412.63191-1-rosenp@gmail.com>
References: <20261227225412.63191-1-rosenp@gmail.com>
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

The inbound and outbound SAs of a transform hold the AES key, and for
GCM the hash key derived from it, but crypto4xx_free_sa() releases
them with plain kfree(). The key stays in freed memory both on rekey
and when the transform is destroyed.

Free them with kfree_sensitive() instead.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index fce8cc03580e..8a3ae8e91938 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -150,9 +150,9 @@ int crypto4xx_alloc_sa(struct crypto4xx_ctx *ctx, u32 size)
 
 void crypto4xx_free_sa(struct crypto4xx_ctx *ctx)
 {
-	kfree(ctx->sa_in);
+	kfree_sensitive(ctx->sa_in);
 	ctx->sa_in = NULL;
-	kfree(ctx->sa_out);
+	kfree_sensitive(ctx->sa_out);
 	ctx->sa_out = NULL;
 	ctx->sa_len = 0;
 }
-- 
2.98.0

