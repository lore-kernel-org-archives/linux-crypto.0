Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745694;
	b=bXs84W+EQDVnk0ldBdKbAX3KbzZNH/q8WfLY6Q6HcCO6Z1RiVMT0ci20/evXipex8xGP
	 YhfzVTVuOfNMZ9C3FegxdPmTetQPsZbJ6w73Dv4O+iAwIGuBPYHKvm7yD9zg+c3XFydi3
	 hJlydOcx5gdDBB6ZPAnqIcnErE37mnMGe3Qrh3f9/mmBulhGd8WS9NCSYYjMxEZjejSmA
	 kIVOlRal+j673/EvepuUQoUADJ81RKkbjN9YaQNSe2OMd1Zfqd2BfCrsnEjYaVRH2Wd1R
	 cmsOE9Czm/OxxyA/ufaPALQsZA/p0hz67tts1/SRznomUHBtApdS7n15c31H7zum/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jn3GXLC9Q8UboeoWYSJU0rwHSy8jTPedsLBCd6nKiJ4=;
	b=IPAWjUiBd1tM53Hh80rIfiyACzMqj6BELVcH3zubZR/Zh03y9zWfkIHyec716KYSSXUs
	 Q7XAEXe4k8dPnX6fp/RwE1uemp349nL+IE+4vvTl+lMH+6Dyckq66Eaqb+i2EcG3Bu+lb
	 HyZiEwrfwFkmJAPwjVH8f87zrSm5pmMwyCVK7QwPbsLJaaxjSIrFR1uUBslFFcWikWTqO
	 NgqPSFcZpRtJIv20RkSaYtZYKsTHvcgIu74w3xlb4GomJv7OZQ7RIGLW7gidjNpsIU9Ve
	 9uhpQ1Aa37jqoTuYlRFgsyiwT2kTZ8hzv1Je6p0gGcwrQcGUUaini3QYUnp7Tyheqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSm7Dk+C;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAC8606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 19:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSm7Dk+C
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14165181eec.1
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 11:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745693; x=1799350493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jn3GXLC9Q8UboeoWYSJU0rwHSy8jTPedsLBCd6nKiJ4=;
        b=JSm7Dk+CMyVZitwJzpHdb7hLW3EpOn2GqKr2666g5kPp/IKJYfi0Q/JqEgS1KaYt+e
         btwcISfoilzkoHFVCPWwcQus8UM9ouNErrLso1ImuabX4bsRvRFp8FnotJBSNpR4h7S/
         bqJUbXrfqVe3o0gzgn/FQp88KSH1i7bTZjL5GeiyDHIm0JoSV0+TX7rgFTtEzHcdJAEn
         aiBxXepYkiL2sB53KzQU2T7sfTD9y1+sWkjoJmNIr2joP1i4gJyWVuz1Z9hWvgoyIMHO
         N3is/XLcwcDboxKLKH7NEnq0Y9hrx9X5H8Mvnmv7sU/O4KiZet6KVoq9Rji8GuQQZGBz
         gLVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745693; x=1799350493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jn3GXLC9Q8UboeoWYSJU0rwHSy8jTPedsLBCd6nKiJ4=;
        b=EZooT5B/gmI2XJzyxAQWYLj/IcSdBdQ9RD8YtBcAJp4Cj3l0Kh5k5HMpzBPcf0I6ky
         Ge2fcQ7PP2O6D93UfAXWpn6q37IZVimNo8W70BkeBytAOMxFXi19PyoXNbTEe0EdKaBZ
         BG9124ka+tK8vDm6j15d8HrfTNxZdhM1Vp/yDcI0QkxHeT0WWD9lUHCK2EPmoOaLkHmQ
         Dfn7h8DmgrfaLIVdmpSUDaCeLPS3yoHUIZbQUc3dbJBMWpVpz3O/YB+RtmLP30nOn7X/
         mXXmnKwgvL5aTW1W5JwNHLqnz5u1GbK78yZBqKh8miEv4slAKwsZYADLp0Fb+uwEPBxx
         PPhw==
X-Forwarded-Encrypted: i=1; AL+hErHhkssvRUW0LWDlAva9GrYZjTtg0LaUA8ueJ3dgDQO36WhWHgIJrwkAqWK1vGBwDKuufcWOEEtvcANf0jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvm+yP2a0gESaSfiibfSciRzWZ9yEcpXf5W1ISLl8ynlaURkew
	G2uiJhdXnvnW2jFpWi3mKkTTeVolNS7GXTU+Y78veIa5M9zFbgjo6yOjW+2xsw==
X-Gm-Gg: AZFdTZdxdHDCH/Z1l0mBpt26/Mbi3qXKahfkKcsWcn1bHxeOrDoGurLcKfSHW0+8cAW
	gAi0cDd0dOWBshE4oOMbzF/EJ2CTYbHUMWMfO/NDogK0BGx692Yjpew7JE+gl18bbgM+pfltYUm
	J1bpoch7iJwZXswpRKmthqCs3WMRO0frju1cniMKRuV6k4jAPXAWA3sVs9df8IJh2Kn/pVKTnmf
	7K5Am1Lthq7YIleWw9TGFRd16CV9yTm7PNkiVck7NiwT+DBldmaWjUPy5t6G9EMtCrcXYXtjHKo
	wGrgRblIPo1+7evuOw5MrfS2AlSnKGvAnSrJQYLuKNumWl+kYe7ECfQF5hiOk5FoeRSvsPjorin
	d63zUUakjpHVZxKRZ+UJsmpsdvKZdN4NQ/yEJ4Cx7GSshiBIo7BtFRqBOrdfJ+9PWQotS2+yrw2
	jcwJ3dXZxQ9FsnGeqrTCJbWPf1kZPZ7uermBUmiFKM/GG1Ayj3dNfiRge93IWawYM54KfKjP4IR
	OHD/pmCO9mvtIhQrvslNzpYXZPXVEm+eYNFCCkXTcFe5e0ocxML/OtrNUyWCIdhh2k59FE4zzbs
	O8MxRVFWGXl5lOvtWSNW7DL62eAIaS2BqIpf8KX0BBdcWcOE3reiEiYSeKEpfcCKpqiEE5/R
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr39245179eec.4.1798745693350;
        Thu, 31 Dec 2026 11:34:53 -0800 (PST)
Received: from raiz ([45.251.35.93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67206521eec.26.2026.12.31.11.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:34:52 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH 3/3] crypto: Require a priority attribute for UPDATEALG
Date: Fri,  1 Jan 2027 01:04:24 +0530
Message-ID: <20261231193424.39466-4-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
References: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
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

The only thing CRYPTO_MSG_UPDATEALG can change is the priority. But the
handler also accepts a message without a priority attribute, in that
case it still tears down every instance spawned from the target
algorithm while changing nothing at all, silently discarding custom
priorities set on those instances.

Reject UPDATEALG messages that do not include a priority attribute to
avoid removing spawned instances when there is no priority update to
apply.

Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/crypto_user.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/crypto/crypto_user.c b/crypto/crypto_user.c
index da7db434eb67..c5e16cf0c581 100644
--- a/crypto/crypto_user.c
+++ b/crypto/crypto_user.c
@@ -251,7 +251,7 @@ static int crypto_update_alg(struct sk_buff *skb, struct nlmsghdr *nlh,
 	if (!null_terminated(p->cru_name) || !null_terminated(p->cru_driver_name))
 		return -EINVAL;
 
-	if (priority && !strlen(p->cru_driver_name))
+	if (!priority || !strlen(p->cru_driver_name))
 		return -EINVAL;
 
 	alg = crypto_alg_match(p, 1);
@@ -262,8 +262,7 @@ static int crypto_update_alg(struct sk_buff *skb, struct nlmsghdr *nlh,
 
 	crypto_remove_spawns(alg, &list, NULL);
 
-	if (priority)
-		alg->cra_priority = nla_get_u32(priority);
+	alg->cra_priority = nla_get_u32(priority);
 
 	up_write(&crypto_alg_sem);
 
-- 
2.53.0

