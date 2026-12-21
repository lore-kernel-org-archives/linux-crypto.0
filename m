Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822515;
	b=SPezPIrleamvO9F5ra1xMynf5xo33x9zXgtVABss5GmQ1D2JMd3TdPL5nqXKox/XfUAM
	 A5xdAlUGoaSwiK6pUbK6hftMyZx8EaLsl6FjvIZ7jw6umlkRDKCu74GclHhoEs2n0yYt7
	 80Bn+fV+6KnODlshQGblSxlxFme2V9KDBL6ipVnQbmBCJQS4RtNnCyI2ZSba/aQUeOHdi
	 345ii3pADzaFm9r/6A/Y2/7RyakLrj2d+nxCM0IIxtA3YOweVB7OKcjHp9ZZxX8OKOogM
	 phGnzoLnPLRetW6wG4jW9FXREXtYo4gim3kyCfAQ+hW1G2U9JEKQ+4RmmqaLmhgHP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p2d5yXl32x0NhoZbg0rISjRsWzfhWOIk+zg9BqeR7ZI=;
	b=SsjLp9bqWLNiAfpSQlVQygRqMrczVYVGoDto0DMTAQ+lkBuSOtklaxsiJ8r8w70sq3xa
	 GYnkZZVhz/GfMDFEOa/jcXYqb0QDOudL/fPiq9VNUJvTvJdOrd8oz8CpQmZ1PCjmpnQRY
	 o9I16XuZoq5B4UvrQj3eApu2U0yRFfUuf/01VjkMr1PPnid69LT6IfPyxJpaU3xxPymyf
	 KjWGY5MrSgNDlx3pSLMOtGzX9gGXYNWmjVcFddKAkvuhnNnC4jc0hHGz50aAhnhMr3sZD
	 +TKZxNHWpXyecDGvoxyZiOXYlkuJdzEj89gmvw1OzA7ZznLRtFghbNOgwHFyE5brxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSpaBvgc;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C15060A2636
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 03:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C15060A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSpaBvgc
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8f515db4bso6369237b3.3
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 19:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822514; x=1798427314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2d5yXl32x0NhoZbg0rISjRsWzfhWOIk+zg9BqeR7ZI=;
        b=cSpaBvgcIBE7SRh5d44LoljMTmbrXeanz1H/uFHAnxoygbZl0kJsX4FGZ+Im9n11zh
         Vwqp4f9p90EQyhGSrj7N1pcLBHygxY2Ta8r/jv+sV8JmRNrNNord1WWT5exJfkzg9RxO
         gXpBT5CKrr8lZRAJQt5lD33o3LMF87uwCsFWWtI1cXYqK/ciFnNr96DEB5mxkL+A6xfD
         KyZ9izz0EkNnF1jBicw+hSDoi0HEu19AqNT6+jrtErInnwpsw50EKJOVMaTttN7Z3fjx
         /iPRpo3Zsu3MjAAiPuySWRegaJW3y0bfHS1bPeebsrXk6+f0y80++RawB9J2u91tYEC5
         cjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822514; x=1798427314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2d5yXl32x0NhoZbg0rISjRsWzfhWOIk+zg9BqeR7ZI=;
        b=AUYcirXhxn77f/Fwrq+sNOtrunkIpXofEl1gLszhS7NNtvbgVzEuxwOcc4Jwa6xfL3
         EZpGj8URcZgxFREpVwbM5OYVWbZrj0bHN3WQx+QkltHQy0Sy+QwSOYWOegRAEkdWneDx
         hPRXn01GU9wKzdD3AeG/x2TckLhnPhJu7Kzhm5ti+9LUOBX05IuqKG3rPaGdPo9FXVvT
         L51vOb4xwX+wGvIhWUM1/W/AOfBQNpHo6FB0vly3iN/COlEj8I92Zwirmcxz5dOsZ/Jd
         JCc/MYWZEe2dSiDc4ibLfkxethEjfkim/rfK/3pjU1oAa9gd3K4ZHcWslrwt1Z5gyKab
         70OA==
X-Forwarded-Encrypted: i=1; AL+hErGGHylE1cKtERHzLjSMt5U723o5r8/PNwLmWmFDH6kzZtaafwMlzbWkPKORbQbfDkGXIBz3fP2tajAIQVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKDNDts0UoeXBrY3i2ZoPEJr2V20k4a1joMFJF1+joX6Bygfxf
	CxZlqSG9ZPjvjvpy1wGh0o20wI8Z6DP/rxv1a1qFkxxy8F7dd5BTfacG
X-Gm-Gg: AZFdTZfk4roro0SArBqmqqPgPju3/1ArVB+NybvAmOzNj9WZ+e9JSM0r+SVN9QkNdE6
	bPAyEDAclknwdeURj3xzCDlyZasyZw8/CG32rLLtzsGgJmWpNgVOL2y/I5b1HqaWv/hI4R3QyuG
	QaXjJNbU2/1tepcJ7oTnu9p/e7A46sJy1+NLk+CKQDJsf7A3XxUrw0LqIAvsQAidF/lXZDf1yp9
	Ng7vA5hCU9rUbGucg3cKFgp4ryPv9Z8o7OdK6Qa5W5QySH/8twA3+HKitzdcttmIZT7uKmkuuUw
	vLG+WH6J5NT9o6IPR+i9AMNvz8JkcuVy4YZhU38UzRBAn/AumemSpvCFlPGZnUkSBZVmNvwSzns
	/uVQPxA8omfXh53bZDRQICKk4+Nw0WNl+jmdfEyuILsPjocQO2nTP9ty/2XfhfQT8pi2yfKuvsg
	d2d/9Rw2+QHUJDb5y5MDLPrGc+yLNZ+jRtyR2YdXCFEjAJDZqKawodQ4N77Fa0tE5NJ4Go5PNdt
	00x5R2L7D3auvftrj5f8P2U0ltJiK19zLVYwt7cDIuvaGzE+7ufM+YQNdWqjTqpP8/sGTmcGcXo
	DJj68ZJQAnYeY8+x2MufUNW9VGC/Hdu4YWmuBhukrX7TCiZsb+7vp5ZEcJsVREf7nMFSNxSAZsI
	1LAkvRw==
X-Received: by 2002:a05:690c:4cb3:b0:8b8:eff3:b3db with SMTP id 00721157ae682-8b8eff3c1femr11644077b3.41.1797822514182;
        Sun, 20 Dec 2026 19:08:34 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:33 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 5/5] crypto: qat - record the remote setup size only after it is validated
Date: Mon, 21 Dec 2026 03:08:26 +0000
Message-ID: <20261221030826.2625330-6-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030826.2625330-1-jameswidner2@gmail.com>
References: <20261221030826.2625330-1-jameswidner2@gmail.com>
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

adf_gen4_vfmig_load_setup() stores the size of the remote setup data in
mdev->remote_setup_size before adf_gen4_vfmig_load_config() has compared
the remote device configuration with the local one, and it returns 0
right away on later calls when that size is set.

When the comparison fails the error is returned, but the size stays set.
qat_vf_resume_write() calls the function again on the next write, and
adf_gen4_vfmig_load_state() calls it before loading the state; both then
succeed without looking at the setup data. A writer that continues after
the failed write gets the state loaded although the capabilities, the
ring to service mapping or the compression capabilities of the source
device were found to be incompatible.

Set remote_setup_size once the configuration has been accepted.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware or through the VFIO ioctl and write() path.
remote_setup_size is cleared only when the device is set up, opened or
reset, so it also stays set from one resume to the next; that is not
changed here.

 drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c b/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
index c79b916fd..de8a64ad2 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
@@ -994,8 +994,6 @@ static int adf_gen4_vfmig_load_setup(struct qat_mig_dev *mdev, int len)
 		return ret;
 	}
 
-	mdev->remote_setup_size = setup_size;
-
 	ret = adf_gen4_vfmig_load_config(accel_dev, vf_nr);
 	if (ret) {
 		dev_err(&GET_DEV(accel_dev),
@@ -1003,6 +1001,8 @@ static int adf_gen4_vfmig_load_setup(struct qat_mig_dev *mdev, int len)
 		return ret;
 	}
 
+	mdev->remote_setup_size = setup_size;
+
 	return 0;
 }
 
-- 
2.43.0

